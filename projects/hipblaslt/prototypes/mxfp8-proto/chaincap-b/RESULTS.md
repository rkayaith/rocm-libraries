# chaincap-b: capped case-study chains with sustained windows

HipBLASLt descriptor dimensions are M = weight rows (H2), N = activation rows/tokens (T), K = reduction length (H1). PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Machine cv350-tnndh2-b04-2.tnn.dcgpu, MI350X gfx950, physical GPUs 4 / PCI 0000:88:00.0, 5 / PCI 0000:98:00.0 and 6 / PCI 0000:e8:00.0, each container logical GPU 0, unchanged 1000 W cap. GPU 7 was unused for compute.

Every reported invocation uses the historical probe bytes and launch specifications, the original binding plus full rotation when activations were shared, sacrificial copies flanking production in both pass directions, three variant orders, and three-second sustained replay per variant/pass with only the last two thirds used. Owned assembly starts from exact historical bytes; mandatory gfx950 hazard fixes are applied where the coordinator ledger has sites. Each Δ is within a paired invocation. Tables report medians over three accepted orders and ranges of those paired Δs. Old Δs are computed only when both historical rows are eligible under the hazard rule. Cross-GPU changes are descriptive, and are not isolated causal estimates of the timer correction. Assembly rows are prototypes, not library timings.

Root free space is checked before every invocation (pause below 100 GiB). Captures and original assembly are read through the read-only /prototypes mount. Mandatory fixed assembly, scripts, manifests, small build artifacts, isolated compiler caches and measurement outputs are written only in this task. The first attempt to duplicate capture archives was abandoned before any timing result was accepted; only this task's duplicate directory was removed. The coordinator's disk pause was obeyed and the task resumed after clearance.

## Completed tables

54 of 54 binding tables have all three accepted orders. The final column is the median of paired final-minus-FlyDSL-best differences.

| M | N | K | Batch | Binding | GPU | Final µs | FlyDSL best µs | Final − best µs |
|---:|---:|---:|---|---|---:|---:|---:|---:|
| 8192 | 8192 | 1280 | big8k-chain1 | full | 6 | 95.944 | 116.752 | -21.088 |
| 8192 | 8192 | 1280 | bigstore-chain1 | full | 6 | 92.367 | 116.544 | -24.178 |
| 8192 | 8192 | 1280 | bigload-chain1 | full | 6 | 90.418 | 116.148 | -25.730 |
| 5120 | 16384 | 2048 | big16k-ch4 | full | 6 | 161.557 | 194.778 | -33.211 |
| 1152 | 8192 | 5120 | m1152big-u1-8192_5120_1152 | full | 6 | 55.652 | 66.391 | -10.561 |
| 1152 | 8192 | 5120 | m1152big-lo1-8192_5120_1152 | full | 6 | 55.957 | 66.553 | -10.647 |
| 1152 | 16384 | 5120 | m1152big-u1-16384_5120_1152 | full | 6 | 100.747 | 120.730 | -20.046 |
| 1152 | 16384 | 5120 | m1152big-lo1-16384_5120_1152 | full | 6 | 100.743 | 120.559 | -19.816 |
| 1152 | 16384 | 5120 | widerow-LQ-fwd | full | 6 | 98.861 | 120.685 | -21.875 |
| 1792 | 2048 | 5120 | midgap-G2048-fwd | full | 6 | 26.555 | 32.597 | -6.113 |
| 1792 | 2048 | 5120 | midgap-F2048-fwd | full | 6 | 26.931 | 32.554 | -5.634 |
| 1792 | 512 | 5120 | m1792n512-chain1 | shared | 6 | 11.882 | 15.500 | -3.625 |
| 1792 | 512 | 5120 | m1792n512-chain1 | full | 6 | 13.031 | 15.791 | -2.740 |
| 1792 | 512 | 5120 | rotgap-timex1-chain-m1792 | full | 6 | 12.709 | 15.792 | -3.077 |
| 1792 | 512 | 5120 | rotgap-times1-chain-m1792 | shared | 6 | 11.452 | 15.500 | -4.066 |
| 1792 | 512 | 5120 | rotgap-times1-chain-m1792 | full | 6 | 12.667 | 15.740 | -3.072 |
| 1792 | 512 | 5120 | widerow-JM-fwd | full | 6 | 12.612 | 15.794 | -3.173 |
| 4096 | 512 | 1280 | m4096mid-f1-512 | full | 6 | 6.371 | 8.370 | -2.001 |
| 4096 | 2048 | 1280 | m4096mid-f1-2048 | full | 6 | 15.611 | 18.893 | -3.316 |
| 1152 | 2048 | 5120 | n2048b-final1 | shared | 6 | 20.789 | 23.782 | -2.993 |
| 1152 | 2048 | 5120 | n2048b-final1 | full | 6 | 22.852 | 24.583 | -1.733 |
| 1152 | 2048 | 5120 | rotgap-timex1-chain-n2048 | full | 6 | 22.247 | 24.504 | -2.244 |
| 1152 | 2048 | 5120 | rotgap-times1-chain-n2048 | shared | 6 | 20.797 | 23.693 | -2.896 |
| 1152 | 2048 | 5120 | rotgap-times1-chain-n2048 | full | 6 | 22.302 | 24.520 | -2.218 |
| 1152 | 2048 | 5120 | widerow-JN-fwd | full | 4 | 22.595 | 25.832 | -3.223 |
| 5120 | 512 | 2048 | widerow-FA-fwd | full | 4 | 10.667 | 13.946 | -3.279 |
| 8192 | 512 | 1280 | widerow-FB-fwd | full | 4 | 9.561 | 13.571 | -4.009 |
| 5120 | 8192 | 2048 | xcdbal-y4-1 | full | 5 | 91.928 | 107.463 | -15.485 |
| 4096 | 16384 | 1280 | bigload-x1-16384_1280_4096 | full | 5 | 95.179 | 117.809 | -22.579 |
| 8192 | 16384 | 1280 | bigload-x1-16384_1280_8192 | full | 4 | 184.896 | 227.153 | -41.282 |
| 1792 | 16384 | 5120 | bigload-x1-16384_5120_1792 | full | 5 | 142.309 | 160.405 | -18.186 |
| 25600 | 16384 | 6144 | bigload-x1-16384_6144_25600 | full | 4 | 2229.110 | 2477.774 | -251.960 |
| 8192 | 2048 | 1280 | bigload-x1-2048_1280_8192 | full | 5 | 26.187 | 30.898 | -4.769 |
| 5120 | 2048 | 2048 | bigload-x1-2048_2048_5120 | full | 5 | 27.223 | 31.976 | -4.752 |
| 25600 | 2048 | 6144 | bigload-x1-2048_6144_25600 | full | 4 | 328.788 | 355.889 | -27.542 |
| 4096 | 8192 | 1280 | bigload-x1-8192_1280_4096 | full | 5 | 49.215 | 61.323 | -12.151 |
| 5120 | 8192 | 2048 | bigload-x1-8192_2048_5120 | full | 5 | 101.831 | 105.974 | -4.269 |
| 1792 | 8192 | 5120 | bigload-x1-8192_5120_1792 | full | 5 | 74.732 | 82.258 | -7.588 |
| 25600 | 8192 | 6144 | bigload-x1-8192_6144_25600 | full | 4 | 1163.566 | 1262.647 | -101.355 |
| 8192 | 16384 | 1280 | bigstore-xa1 | full | 5 | 191.361 | 223.744 | -32.030 |
| 4096 | 8192 | 1280 | bigstore-xb1 | full | 5 | 49.751 | 61.282 | -11.521 |
| 4096 | 16384 | 1280 | bigstore-xc1 | full | 5 | 99.434 | 117.736 | -18.317 |
| 1792 | 16384 | 5120 | bigstore-xd-fwd | full | 5 | 144.701 | 160.487 | -15.572 |
| 1792 | 8192 | 5120 | bigstore-xe-fwd | full | 6 | 74.006 | 80.951 | -6.890 |
| 25600 | 2048 | 6144 | bigstore-xi-fwd | full | 6 | 312.117 | 345.837 | -33.720 |
| 5120 | 16384 | 2048 | xcdbal-o5-1 | full | 6 | 162.661 | 195.144 | -32.476 |
| 1152 | 2048 | 5120 | ntstores-n2048-r1 | shared | 6 | 19.582 | 23.614 | -4.055 |
| 1152 | 2048 | 5120 | ntstores-n2048-r1 | full | 6 | 22.137 | 24.491 | -2.332 |
| 1152 | 2048 | 5120 | nt2048-r1-2048_5120_1152 | full | 4 | 21.828 | 25.888 | -4.059 |
| 5120 | 512 | 2048 | nt2048-r1-512_2048_5120 | full | 4 | 10.575 | 13.988 | -3.419 |
| 8192 | 512 | 1280 | nt2048-r1-512_1280_8192 | full | 4 | 9.349 | 13.533 | -4.190 |
| 1152 | 2048 | 5120 | n2048b-original-chain | shared | 6 | 24.279 | 23.681 | +0.605 |
| 1152 | 2048 | 5120 | n2048b-original-chain | full | 6 | 27.285 | 24.516 | +2.725 |
| 1792 | 2048 | 5120 | midgap-wide-row-loo | full | 4 | 27.356 | 33.377 | -6.025 |

Step sign changes:

- M=1792 N=512 K=5120 `m1792n512-chain1/c5-sp` (full) -0.033 → +0.025 µs.
- M=1792 N=512 K=5120 `rotgap-times1-chain-m1792/h2` (full) -0.383 → +0.043 µs.
- M=1152 N=2048 K=5120 `rotgap-times1-chain-n2048/b2` (shared) -0.032 → +0.033 µs (within copy spread).
- M=1152 N=2048 K=5120 `rotgap-times1-chain-n2048/c7` (shared) +0.013 → -0.011 µs (within copy spread).
- M=1152 N=2048 K=5120 `rotgap-times1-chain-n2048/c7` (full) +0.013 → -0.482 µs.
- M=1792 N=8192 K=5120 `bigload-x1-8192_5120_1792/new` (full) +0.367 → -0.129 µs.
- M=1792 N=8192 K=5120 `bigstore-xe-fwd/s1` (full) -0.709 → +0.077 µs.
- M=5120 N=512 K=2048 `nt2048-r1-512_2048_5120/nt` (full) -0.005 → +0.004 µs (within copy spread).
- M=8192 N=512 K=1280 `nt2048-r1-512_1280_8192/nt` (full) -0.011 → +0.001 µs (new range spans zero) (within copy spread).
- M=1152 N=2048 K=5120 `n2048b-original-chain/A1w8` (full) -0.444 → +0.269 µs.

## Power eligibility and coverage

All 22 selected shapes have logged board-power peaks of at least 950 W; no assigned shape is skipped. The emitter sweep accounts for shapes beyond the individually named chains. Eligibility is based on logged peaks, so M=4096 N=512 K=1280 remains eligible even though its sustained median power can be below the cap. [eligibility.json](specs/eligibility.json) records the exact historical files. [binding-audit.json](specs/binding-audit.json) records the historical pointer counts and selected shared/full bindings.

| M | N | K | Logged peak W |
|---:|---:|---:|---:|
| 1152 | 2048 | 5120 | 1018 |
| 1152 | 8192 | 5120 | 1029 |
| 1152 | 16384 | 5120 | 1018 |
| 1792 | 512 | 5120 | 1008 |
| 1792 | 2048 | 5120 | 1020 |
| 1792 | 8192 | 5120 | 1028 |
| 1792 | 16384 | 5120 | 1042 |
| 4096 | 512 | 1280 | 1000 |
| 4096 | 2048 | 1280 | 1008 |
| 4096 | 8192 | 1280 | 1024 |
| 4096 | 16384 | 1280 | 1018 |
| 5120 | 512 | 2048 | 1008 |
| 5120 | 2048 | 2048 | 1023 |
| 5120 | 8192 | 2048 | 1022 |
| 5120 | 16384 | 2048 | 1022 |
| 8192 | 512 | 1280 | 1015 |
| 8192 | 2048 | 1280 | 1017 |
| 8192 | 8192 | 1280 | 1021 |
| 8192 | 16384 | 1280 | 1021 |
| 25600 | 2048 | 6144 | 1021 |
| 25600 | 8192 | 6144 | 1032 |
| 25600 | 16384 | 6144 | 1024 |

## M=8192 N=8192 K=1280: big8k-chain1 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 120.444 | — |  |
| Hand-written base (`c1`) | hand-written assembly | prod | -16.722 | 103.523 | -16.694 (-17.879 to -16.222) |  |
| tail-overlap (`c2`) | hand-written assembly | c1 | -0.983 | 102.739 | -0.785 (-0.998 to -0.606) |  |
| prefetch-across-persistent (`c3`) | hand-written assembly | c2 | -6.125 | 96.807 | -6.199 (-6.338 to -5.545) |  |
| output-store-hint (sc1) (`c4`) | hand-written assembly | c3 | -1.286 | 95.944 | -0.876 (-0.882 to -0.686) |  |
| FlyDSL f2x0 | FlyDSL | c4 − FlyDSL | -21.724 | 117.188 | -21.440 (-21.524 to -21.055) |  |
| FlyDSL f4x0 | FlyDSL | c4 − FlyDSL | -21.622 | 117.003 | -21.091 (-21.598 to -20.882) |  |
| FlyDSL f1x0 | FlyDSL | c4 − FlyDSL | -21.630 | 117.042 | -21.088 (-21.478 to -20.921) |  |
| FlyDSL pw2x4 | FlyDSL | c4 − FlyDSL | -21.692 | 117.264 | -21.320 (-21.505 to -21.315) |  |
| FlyDSL pw0x4 | FlyDSL | c4 − FlyDSL | -21.813 | 117.098 | -21.154 (-21.496 to -20.044) |  |
| FlyDSL flydsl | FlyDSL | c4 − FlyDSL | -21.781 | 117.114 | -21.199 (-21.451 to -19.922) |  |
| FlyDSL best per invocation | FlyDSL | c4 − FlyDSL | -21.484 | 116.752 | -21.088 (-21.154 to -19.922) |  |

32 slots; maximum identical-copy difference 0.426 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `ea2cd604fdd0d168a9dfdf864da51af1d26033ee`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `f2x0` vs `pw2x4`: -0.097 → +0.019 µs (within copy spread).
- `f2x0` vs `pw0x4`: -0.173 → +0.286 µs (within copy spread).
- `f2x0` vs `flydsl`: -0.088 → +0.241 µs (within copy spread).
- `f4x0` vs `pw0x4`: -0.213 → +0.444 µs.
- `f4x0` vs `flydsl`: -0.158 → +0.399 µs (within copy spread).
- `f1x0` vs `pw0x4`: -0.329 → +0.324 µs (within copy spread).
- `f1x0` vs `flydsl`: -0.297 → +0.279 µs (within copy spread).
- `pw2x4` vs `pw0x4`: -0.049 → +0.166 µs (within copy spread).

## M=8192 N=8192 K=1280: bigstore-chain1 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 120.541 | — |  |
| Prior big8k final (`c4`) | hand-written assembly | prod | -25.198 | 95.766 | -24.775 (-25.387 to -24.652) |  |
| k-order-snake (`c5`) | hand-written assembly | c4 | -0.969 | 93.903 | -1.844 (-2.169 to -1.448) |  |
| burst-store-writeback (`c6`) | hand-written assembly | c5 | -2.277 | 92.367 | -1.463 (-1.637 to -1.352) |  |
| FlyDSL f1x0 | FlyDSL | c6 − FlyDSL | -25.261 | 116.754 | -24.469 (-24.756 to -24.178) |  |
| FlyDSL f2x0 | FlyDSL | c6 − FlyDSL | -25.256 | 116.882 | -24.583 (-24.596 to -24.357) |  |
| FlyDSL f4x0 | FlyDSL | c6 − FlyDSL | -25.167 | 116.717 | -24.432 (-24.443 to -24.271) |  |
| FlyDSL pw2x4 | FlyDSL | c6 − FlyDSL | -24.192 | 117.104 | -24.664 (-24.973 to -24.401) |  |
| FlyDSL pw0x4 | FlyDSL | c6 − FlyDSL | -23.294 | 117.115 | -24.748 (-24.975 to -24.548) |  |
| FlyDSL flydsl | FlyDSL | c6 − FlyDSL | -24.382 | 116.940 | -24.501 (-24.776 to -23.697) |  |
| FlyDSL best per invocation | FlyDSL | c6 − FlyDSL | -23.294 | 116.544 | -24.178 (-24.443 to -23.697) |  |

32 slots; maximum identical-copy difference 0.269 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `574c5f147790b69d8f1292549265f05567685e6c`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `f1x0` vs `f2x0`: +0.011 → -0.127 µs (within copy spread).
- `f1x0` vs `pw2x4`: +1.002 → -0.223 µs (within copy spread).
- `f1x0` vs `pw0x4`: +1.979 → -0.506 µs.
- `f2x0` vs `pw2x4`: +0.998 → -0.081 µs (within copy spread).
- `f2x0` vs `pw0x4`: +1.927 → -0.379 µs.
- `f4x0` vs `pw2x4`: +1.032 → -0.221 µs (within copy spread).
- `f4x0` vs `pw0x4`: +1.866 → -0.477 µs.
- `f4x0` vs `flydsl`: +0.801 → -0.057 µs (within copy spread).
- `pw2x4` vs `pw0x4`: +0.834 → -0.002 µs (within copy spread).
- `pw2x4` vs `flydsl`: -0.113 → +0.164 µs (within copy spread).
- `pw0x4` vs `flydsl`: -1.118 → +0.047 µs (within copy spread).

## M=8192 N=8192 K=1280: bigload-chain1 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 120.163 | — |  |
| Prior bigstore final (`c6`) | hand-written assembly | prod | -28.618 | 92.271 | -27.892 (-28.534 to -27.601) |  |
| short-store-rounds + pipelined-output-conversion (`b1`) | hand-written assembly | c6 | -1.109 | 91.165 | -1.162 (-1.323 to -1.106) |  |
| shared-token-scales (`b2`) | hand-written assembly | b1 | -0.261 | 90.742 | -0.423 (-0.472 to -0.336) |  |
| vgpr-half-accumulators (`b3`) | hand-written assembly | b2 | -0.358 | 90.418 | -0.324 (-0.441 to -0.313) |  |
| Without shared-token-scales (`l_sbl`) | hand-written assembly | b3 | +0.314 | 90.740 | +0.333 (+0.322 to +0.504) |  |
| Without precise lgkmcnt (`l_lgp`) | hand-written assembly | b3 | -0.010 | 90.357 | -0.052 (-0.062 to +0.020) |  |
| Unbatched conversion, no vgpr-half-accumulators (`l_cvp`) | hand-written assembly | b3 | +0.352 | 90.565 | +0.237 (+0.118 to +0.439) |  |
| 8 KB store rounds, no shared scales / VGPR half accumulators (`l_qrb`) | hand-written assembly | b3 | +1.501 | 92.020 | +1.602 (+1.576 to +1.982) |  |
| FlyDSL f1x0 | FlyDSL | b3 − FlyDSL | -27.334 | 116.804 | -26.510 (-26.678 to -26.027) |  |
| FlyDSL f2x0 | FlyDSL | b3 − FlyDSL | -27.280 | 116.858 | -26.507 (-26.732 to -26.019) |  |
| FlyDSL f4x0 | FlyDSL | b3 − FlyDSL | -27.414 | 116.965 | -26.797 (-26.839 to -26.097) |  |
| FlyDSL pw2x4 | FlyDSL | b3 − FlyDSL | -26.309 | 116.148 | -25.730 (-26.795 to -25.514) |  |
| FlyDSL pw0x4 | FlyDSL | b3 − FlyDSL | -26.301 | 116.855 | -26.730 (-26.885 to -25.578) |  |
| FlyDSL flydsl | FlyDSL | b3 − FlyDSL | -26.280 | 116.810 | -26.685 (-26.765 to -25.675) |  |
| FlyDSL best per invocation | FlyDSL | b3 − FlyDSL | -26.280 | 116.148 | -25.730 (-26.678 to -25.514) |  |

32 slots; maximum identical-copy difference 0.189 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `b2` vs `l_sbl`: +0.044 → -0.020 µs (within copy spread).
- `f1x0` vs `f4x0`: +0.069 → -0.161 µs (within copy spread).
- `f1x0` vs `pw0x4`: +1.118 → -0.051 µs (within copy spread).
- `f1x0` vs `flydsl`: +1.279 → -0.006 µs (within copy spread).
- `pw2x4` vs `pw0x4`: +0.008 → -0.063 µs (within copy spread).
- `pw2x4` vs `flydsl`: +0.048 → -0.160 µs (within copy spread).

## M=5120 N=16384 K=2048: big16k-ch4 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 205.684 | — |  |
| tuned-kernels (`tw8`) | as shipped: generated / launch parameter | prod | +1.800 | 206.544 | +0.794 (+0.767 to +0.860) |  |
| Hand-written base (`c1`) | hand-written assembly | prod | -6.851 | 200.044 | -5.504 (-5.640 to -5.019) |  |
| whole-line-output-store (`c2`) | hand-written assembly | c1 | -26.722 | 173.697 | -26.359 (-26.641 to -26.325) |  |
| instruction-cache-fit (`c3`) | hand-written assembly | c2 | +0.094 | 173.597 | +0.091 (-0.239 to +0.144) |  |
| output-store-hint (nt) (`c4`) | hand-written assembly | c3 | +0.213 | 174.065 | +0.456 (+0.212 to +0.586) |  |
| tail-overlap (`c5`) | hand-written assembly | c4 | -1.176 | 172.848 | -1.051 (-1.218 to -0.950) |  |
| prefetch-across-persistent (`c6`) | hand-written assembly | c5 | -6.678 | 165.704 | -7.053 (-7.265 to -7.024) |  |
| xcd-grouping (4 → 8 token tiles) (`c7`) | hand-written assembly | c6 | -0.703 | 164.213 | -1.755 (-1.992 to -1.370) |  |
| epilogue-overlap (`c8`) | hand-written assembly | c7 | -0.372 | 164.035 | -0.143 (-0.332 to +0.086) |  |
| store-spread (`c9`) | hand-written assembly | c8 | -2.238 | 162.097 | -1.888 (-1.938 to -1.683) |  |
| last-tile-quarters (`c10`) | hand-written assembly | c9 | -0.198 | 161.557 | -0.567 (-0.598 to -0.502) |  |
| FlyDSL f1x4 | FlyDSL | c10 − FlyDSL | -33.151 | 195.009 | -33.412 (-33.510 to -33.226) |  |
| FlyDSL f3x4 | FlyDSL | c10 − FlyDSL | -33.077 | 194.976 | -33.217 (-33.477 to -33.134) |  |
| FlyDSL f4x4 | FlyDSL | c10 − FlyDSL | -33.140 | 195.012 | -33.259 (-33.513 to -33.211) |  |
| FlyDSL flydsl | FlyDSL | c10 − FlyDSL | -33.280 | 194.778 | -33.279 (-33.308 to -33.022) |  |
| FlyDSL best per invocation | FlyDSL | c10 − FlyDSL | -32.946 | 194.778 | -33.211 (-33.279 to -33.022) |  |

16 slots; maximum identical-copy difference 0.792 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `1cb3af6d167a9d64e967ccec9069cb1b7e5ff4c0`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1152 N=8192 K=5120: m1152big-u1-8192_5120_1152 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 64.351 | — |  |
| balanced-tile-m1152 (`c8_m0`) | hand-written assembly | prod | +5.176 | 69.978 | +5.772 (+5.627 to +5.772) |  |
| whole-row-activation-copies (`c8_m2`) | hand-written assembly | c8_m0 | -9.555 | 59.621 | -10.496 (-10.570 to -10.357) |  |
| operand-sharing-2x2 (`c8_q`) | hand-written assembly | c8_m2 | -4.010 | 55.652 | -3.883 (-3.973 to -3.825) |  |
| FlyDSL fs0 | FlyDSL | c8_q − FlyDSL | -11.405 | 66.405 | -10.739 (-10.757 to -10.621) |  |
| FlyDSL fs1 | FlyDSL | c8_q − FlyDSL | -11.315 | 66.423 | -10.767 (-10.775 to -10.751) |  |
| FlyDSL fs2 | FlyDSL | c8_q − FlyDSL | -11.521 | 66.431 | -10.739 (-10.928 to -10.561) |  |
| FlyDSL fs3 | FlyDSL | c8_q − FlyDSL | -17.296 | 73.376 | -17.724 (-17.732 to -17.599) |  |
| FlyDSL fs4 | FlyDSL | c8_q − FlyDSL | -12.416 | 67.094 | -11.346 (-11.442 to -11.211) |  |
| FlyDSL fb0 | FlyDSL | c8_q − FlyDSL | -11.713 | 67.536 | -11.666 (-11.907 to -11.150) |  |
| FlyDSL fb1 | FlyDSL | c8_q − FlyDSL | -12.405 | 68.081 | -12.271 (-12.429 to -11.325) |  |
| FlyDSL fb2 | FlyDSL | c8_q − FlyDSL | -13.305 | 68.529 | -12.659 (-13.165 to -12.617) |  |
| FlyDSL fb3 | FlyDSL | c8_q − FlyDSL | -12.818 | 67.088 | -11.257 (-11.695 to -11.217) |  |
| FlyDSL flydsl | FlyDSL | c8_q − FlyDSL | -11.548 | 66.542 | -10.671 (-10.911 to -10.260) |  |
| FlyDSL best per invocation | FlyDSL | c8_q − FlyDSL | -11.223 | 66.391 | -10.561 (-10.739 to -10.260) |  |

9 slots; maximum identical-copy difference 0.450 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d19943791fee66ee334f86789c6eea3bc7d06111`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs1`: +0.139 → -0.018 µs (within copy spread).
- `fs0` vs `fs2`: -0.299 → +0.018 µs (within copy spread).
- `fs0` vs `flydsl`: +0.079 → -0.051 µs (within copy spread).
- `fs1` vs `fs2`: -0.206 → +0.036 µs (within copy spread).
- `fs1` vs `flydsl`: -0.116 → +0.096 µs (within copy spread).
- `fs2` vs `flydsl`: -0.027 → +0.017 µs (within copy spread).
- `fs4` vs `fb0`: +0.629 → -0.320 µs (within copy spread).
- `fs4` vs `fb1`: +0.197 → -0.925 µs.
- `fs4` vs `fb3`: -0.402 → +0.129 µs (within copy spread).
- `fb0` vs `fb3`: -1.031 → +0.448 µs (within copy spread).
- `fb1` vs `fb3`: -0.413 → +1.054 µs.

## M=1152 N=8192 K=5120: m1152big-lo1-8192_5120_1152 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 64.382 | — |  |
| operand-sharing-2x2 (`c8_q`) | hand-written assembly | prod | -8.288 | 55.957 | -8.447 (-8.489 to -8.406) |  |
| Without weight-sharing-xcd-map (`lo_xcd`) | hand-written assembly | c8_q | +2.197 | 58.199 | +2.249 (+2.236 to +2.251) |  |
| Two LDS stages (`lo_s2`) | hand-written assembly | c8_q | +11.650 | 68.139 | +12.177 (+12.081 to +12.225) |  |
| Without whole-line-output-store (`lo_sto`) | hand-written assembly | c8_q | +2.641 | 58.623 | +2.660 (+2.632 to +2.701) |  |
| Previous weight-read lookahead (`lo_r3`) | hand-written assembly | c8_q | -0.040 | 55.901 | -0.062 (-0.109 to +0.030) |  |
| 144 × 256 tile (`lo_2x2`) | hand-written assembly | c8_q | +3.593 | 59.783 | +3.826 (+3.784 to +3.842) |  |
| FlyDSL fl0 | FlyDSL | c8_q − FlyDSL | -10.939 | 66.666 | -10.709 (-11.478 to -10.647) |  |
| FlyDSL fl1 | FlyDSL | c8_q − FlyDSL | -10.858 | 66.722 | -10.829 (-11.467 to -10.595) |  |
| FlyDSL fl2 | FlyDSL | c8_q − FlyDSL | -11.412 | 67.573 | -11.680 (-11.705 to -11.613) |  |
| FlyDSL flydsl | FlyDSL | c8_q − FlyDSL | — | 66.697 | -10.779 (-11.484 to -10.734) |  |
| FlyDSL best per invocation | FlyDSL | c8_q − FlyDSL | -10.858 | 66.553 | -10.647 (-10.734 to -10.595) |  |

9 slots; maximum identical-copy difference 0.094 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d19943791fee66ee334f86789c6eea3bc7d06111`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1152 N=16384 K=5120: m1152big-u1-16384_5120_1152 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 126.740 | — |  |
| 144 × 256 base (`c16_m2`) | hand-written assembly | prod | -8.341 | 117.874 | -8.995 (-9.051 to -8.866) |  |
| prefetch-across-persistent (`c16_n3p`) | hand-written assembly | c16_m2 | -0.879 | 117.167 | -0.577 (-0.735 to -0.473) |  |
| operand-sharing-2x2 (`c16_q1`) | hand-written assembly | c16_n3p | -11.939 | 104.267 | -12.782 (-12.954 to -12.751) |  |
| late-second-barrier (`c16_q`) | hand-written assembly | c16_q1 | -3.595 | 100.747 | -3.520 (-3.579 to -3.427) |  |
| FlyDSL fs0 | FlyDSL | c16_q − FlyDSL | -36.182 | 137.404 | -36.657 (-36.788 to -36.141) |  |
| FlyDSL fs1 | FlyDSL | c16_q − FlyDSL | -21.206 | 122.583 | -21.807 (-21.887 to -21.464) |  |
| FlyDSL fs2 | FlyDSL | c16_q − FlyDSL | -37.334 | 138.513 | -37.394 (-38.061 to -37.184) |  |
| FlyDSL fs3 | FlyDSL | c16_q − FlyDSL | -23.337 | 123.449 | -22.780 (-22.815 to -22.168) |  |
| FlyDSL fs4 | FlyDSL | c16_q − FlyDSL | -44.349 | 144.223 | -43.475 (-43.905 to -42.897) |  |
| FlyDSL fs5 | FlyDSL | c16_q − FlyDSL | -26.486 | 127.145 | -26.511 (-26.706 to -25.973) |  |
| FlyDSL fs6 | FlyDSL | c16_q − FlyDSL | -28.751 | 129.404 | -28.770 (-29.048 to -28.161) |  |
| FlyDSL fb0 | FlyDSL | c16_q − FlyDSL | -21.557 | 120.730 | -20.046 (-20.286 to -19.611) |  |
| FlyDSL fb1 | FlyDSL | c16_q − FlyDSL | -29.443 | 130.883 | -30.248 (-30.722 to -29.565) |  |
| FlyDSL flydsl | FlyDSL | c16_q − FlyDSL | -23.468 | 124.094 | -23.460 (-23.489 to -22.229) |  |
| FlyDSL best per invocation | FlyDSL | c16_q − FlyDSL | -20.855 | 120.730 | -20.046 (-20.286 to -19.611) |  |

5 slots; maximum identical-copy difference 0.259 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d19943791fee66ee334f86789c6eea3bc7d06111`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs1` vs `fb0`: -0.506 → +1.762 µs.
- `fs3` vs `flydsl`: +0.007 → -0.645 µs.

## M=1152 N=16384 K=5120: m1152big-lo1-16384_5120_1152 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 126.619 | — |  |
| late-second-barrier (`c16_q`) | hand-written assembly | prod | -25.409 | 100.743 | -25.876 (-26.209 to -25.780) |  |
| Without weight-sharing-xcd-map (`lo_xcd`) | hand-written assembly | c16_q | +10.076 | 111.732 | +10.980 (+10.955 to +11.157) |  |
| Without whole-line-output-store (`lo_sto`) | hand-written assembly | c16_q | +7.963 | 108.846 | +8.094 (+7.875 to +8.322) |  |
| Without late-second-barrier (`lo_late`) | hand-written assembly | c16_q | +3.745 | 104.338 | +3.586 (+3.531 to +3.704) |  |
| Persistent 144 × 256 tile (`lo_2x2`) | hand-written assembly | c16_q | +16.045 | 117.196 | +16.487 (+16.221 to +16.515) |  |
| FlyDSL fl0 | FlyDSL | c16_q − FlyDSL | -21.774 | 122.496 | -21.787 (-21.805 to -21.638) |  |
| FlyDSL fl1 | FlyDSL | c16_q − FlyDSL | -21.861 | 120.559 | -19.816 (-20.037 to -19.756) |  |
| FlyDSL flydsl | FlyDSL | c16_q − FlyDSL | — | 123.578 | -22.826 (-23.110 to -22.820) |  |
| FlyDSL best per invocation | FlyDSL | c16_q − FlyDSL | -21.774 | 120.559 | -19.816 (-20.037 to -19.756) |  |

5 slots; maximum identical-copy difference 0.309 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d19943791fee66ee334f86789c6eea3bc7d06111`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fl0` vs `fl1`: -0.087 → +1.822 µs.

## M=1152 N=16384 K=5120: widerow-LQ-fwd (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 126.581 | — |  |
| Previous m1152big final (`q16`) | hand-written assembly | prod | -26.800 | 100.657 | -25.895 (-25.988 to -25.800) |  |
| wide-row-activation-copies (column staggered) (`p16s`) | hand-written assembly | q16 | -1.614 | 98.861 | -1.795 (-2.039 to -1.557) |  |
| Wide-row copies, one pair region (`p16`) | hand-written assembly | q16 | +3.008 | 103.330 | +2.649 (+2.623 to +2.677) |  |
| FlyDSL fa | FlyDSL | p16s − FlyDSL | -23.494 | 120.685 | -21.875 (-21.920 to -21.462) |  |
| FlyDSL fb | FlyDSL | p16s − FlyDSL | -25.475 | 123.736 | -24.563 (-25.122 to -24.510) |  |
| FlyDSL flydsl | FlyDSL | p16s − FlyDSL | -25.434 | 123.626 | -24.753 (-25.067 to -24.403) |  |
| FlyDSL best per invocation | FlyDSL | p16s − FlyDSL | -23.494 | 120.685 | -21.875 (-21.920 to -21.462) |  |

5 slots; maximum identical-copy difference 0.102 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `72efc2640f2b61553cb3b8b28cb0002cdb8745f4`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1792 N=2048 K=5120: midgap-G2048-fwd (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 37.551 | — |  |
| Coverage base (`b0`) | hand-written assembly | prod | -6.005 | 31.173 | -6.044 (-6.440 to -5.822) |  |
| nontemporal-weights removed (`b0pw`) | hand-written assembly | b0 | -1.725 | 30.078 | -1.116 (-1.591 to -1.090) |  |
| output-store-hint (nt) (`c1`) | hand-written assembly | b0pw | -1.434 | 28.347 | -1.727 (-1.731 to -1.582) |  |
| grouped-activation-prefetch (`c2`) | hand-written assembly | c1 | -1.045 | 27.650 | -0.797 (-0.862 to -0.697) |  |
| load-spread (`e7`) | hand-written assembly | c2 | -0.070 | 27.548 | -0.089 (-0.147 to -0.085) |  |
| tail-overlap (`f1`) | hand-written assembly | e7 | -0.164 | 27.309 | -0.170 (-0.252 to -0.150) |  |
| AIHPBLAS-5999-compact-scales (`k3`) | hand-written assembly | f1 | -0.344 | 26.973 | -0.332 (-0.368 to -0.324) |  |
| wide-row-activation-copies (`r2a`) | hand-written assembly | k3 | -0.355 | 26.686 | -0.287 (-0.314 to -0.271) |  |
| weight-refill-spread (`r2g`) | hand-written assembly | r2a | -0.125 | 26.555 | -0.149 (-0.216 to -0.131) |  |
| nt weights restored (`lo5_w`) | hand-written assembly | r2g | +1.547 | 28.471 | +1.916 (+1.752 to +2.151) |  |
| Plain output stores (`lo5_nt`) | hand-written assembly | r2g | +0.810 | 27.433 | +0.878 (+0.860 to +0.957) |  |
| Without load-spread / weight-refill-spread (`lo5_sp0`) | hand-written assembly | r2g | +0.582 | 27.105 | +0.620 (+0.522 to +0.649) |  |
| Without tail-overlap (`lo5_tl`) | hand-written assembly | r2g | +0.073 | 26.537 | +0.063 (-0.109 to +0.084) |  |
| Expanded scales (`lo5_cs`) | hand-written assembly | r2g | +0.159 | 26.783 | +0.271 (+0.094 to +0.330) |  |
| FlyDSL fb1 | FlyDSL | r2g − FlyDSL | -6.302 | 32.843 | -6.376 (-6.390 to -6.232) |  |
| FlyDSL fb2 | FlyDSL | r2g − FlyDSL | -6.443 | 32.919 | -6.336 (-6.587 to -6.152) |  |
| FlyDSL flydsl | FlyDSL | r2g − FlyDSL | -5.999 | 32.597 | -6.113 (-6.144 to -5.892) |  |
| FlyDSL best per invocation | FlyDSL | r2g − FlyDSL | -5.999 | 32.597 | -6.113 (-6.144 to -5.892) |  |

21 slots; maximum identical-copy difference 0.375 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `5d1363b848e9fb8a4336e8cdb389c57f170d5364`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `c1` vs `lo5_w`: +0.536 → -0.142 µs (within copy spread).

## M=1792 N=2048 K=5120: midgap-F2048-fwd (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 37.091 | — |  |
| AIHPBLAS-5999-compact-scales (`k3`) | hand-written assembly | prod | -10.732 | 26.931 | -10.160 (-10.192 to -9.995) |  |
| Without grouped-activation-prefetch (`lo3_bp`) | hand-written assembly | k3 | +1.150 | 27.935 | +1.014 (+0.916 to +1.034) |  |
| FlyDSL fb1 | FlyDSL | k3 − FlyDSL | -5.769 | 32.811 | -5.888 (-5.919 to -5.880) |  |
| FlyDSL fb2 | FlyDSL | k3 − FlyDSL | -5.886 | 32.860 | -5.940 (-6.088 to -5.099) |  |
| FlyDSL flydsl | FlyDSL | k3 − FlyDSL | -5.555 | 32.554 | -5.634 (-5.647 to -5.592) |  |
| FlyDSL best per invocation | FlyDSL | k3 − FlyDSL | -5.555 | 32.554 | -5.634 (-5.647 to -5.099) |  |

21 slots; maximum identical-copy difference 0.040 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `5d1363b848e9fb8a4336e8cdb389c57f170d5364`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1792 N=512 K=5120: m1792n512-chain1 (shared activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 24.606 | — |  |
| Hand-written base (`c1-hw`) | hand-written assembly | prod | -4.638 | 20.124 | -4.483 (-4.499 to -4.456) |  |
| nontemporal-weights removed (`c2-pla`) | hand-written assembly | c1-hw | -4.227 | 15.828 | -4.295 (-4.334 to -4.284) |  |
| weight-sharing-xcd-map (`c3-xcd`) | hand-written assembly | c2-pla | -2.356 | 13.471 | -2.361 (-2.367 to -2.322) |  |
| lds-read-prefetch (`c4-lrp`) | hand-written assembly | c3-xcd | -0.334 | 13.134 | -0.341 (-0.341 to -0.327) |  |
| scale-preload (`c5-sp`) | hand-written assembly | c4-lrp | -0.033 | 13.091 | -0.039 (-0.042 to -0.030) |  |
| whole-line-output-store (`c6-wl`) | hand-written assembly | c5-sp | -0.291 | 12.798 | -0.293 (-0.296 to -0.293) |  |
| load-spread (`c7-ls`) | hand-written assembly | c6-wl | -0.604 | 12.214 | -0.595 (-0.596 to -0.581) |  |
| output-store-hint (`c8-nt`) | hand-written assembly | c7-ls | -0.141 | 12.060 | -0.141 (-0.156 to -0.138) |  |
| epilogue-trim (`c9-et`) | hand-written assembly | c8-nt | -0.035 | 12.022 | -0.039 (-0.046 to -0.030) |  |
| aligned-scale-reads (`c10-asr`) | hand-written assembly | c9-et | -0.130 | 11.882 | -0.137 (-0.147 to -0.129) |  |
| FlyDSL nb5 | FlyDSL | c10-asr − FlyDSL | -3.677 | 15.516 | -3.634 (-3.673 to -3.630) |  |
| FlyDSL nb7 | FlyDSL | c10-asr − FlyDSL | -3.660 | 15.500 | -3.625 (-3.685 to -3.612) |  |
| FlyDSL frozen_best | FlyDSL | c10-asr − FlyDSL | — | 15.544 | -3.669 (-3.712 to -3.659) |  |
| FlyDSL flydsl | FlyDSL | c10-asr − FlyDSL | -3.649 | 15.526 | -3.651 (-3.705 to -3.632) |  |
| FlyDSL best per invocation | FlyDSL | c10-asr − FlyDSL | -3.649 | 15.500 | -3.625 (-3.673 to -3.612) |  |

48 slots; maximum identical-copy difference 0.026 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `900af0299729fcbfe2adf326c3dc0e4e8c34fbda`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `nb5` vs `flydsl`: +0.042 → -0.020 µs (within copy spread).
- `nb7` vs `flydsl`: +0.011 → -0.020 µs (within copy spread).

## M=1792 N=512 K=5120: m1792n512-chain1 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 26.049 | — |  |
| Hand-written base (`c1-hw`) | hand-written assembly | prod | -4.638 | 23.450 | -2.601 (-2.612 to -2.560) |  |
| nontemporal-weights removed (`c2-pla`) | hand-written assembly | c1-hw | -4.227 | 16.397 | -7.053 (-7.071 to -7.027) |  |
| weight-sharing-xcd-map (`c3-xcd`) | hand-written assembly | c2-pla | -2.356 | 14.079 | -2.318 (-2.327 to -2.316) |  |
| lds-read-prefetch (`c4-lrp`) | hand-written assembly | c3-xcd | -0.334 | 13.826 | -0.250 (-0.264 to -0.247) |  |
| scale-preload (`c5-sp`) | hand-written assembly | c4-lrp | -0.033 | 13.849 | +0.025 (+0.009 to +0.034) | YES |
| whole-line-output-store (`c6-wl`) | hand-written assembly | c5-sp | -0.291 | 13.539 | -0.309 (-0.311 to -0.298) |  |
| load-spread (`c7-ls`) | hand-written assembly | c6-wl | -0.604 | 13.284 | -0.254 (-0.257 to -0.247) |  |
| output-store-hint (`c8-nt`) | hand-written assembly | c7-ls | -0.141 | 13.137 | -0.148 (-0.151 to -0.145) |  |
| epilogue-trim (`c9-et`) | hand-written assembly | c8-nt | -0.035 | 13.092 | -0.043 (-0.057 to -0.037) |  |
| aligned-scale-reads (`c10-asr`) | hand-written assembly | c9-et | -0.130 | 13.031 | -0.061 (-0.064 to -0.050) |  |
| FlyDSL nb5 | FlyDSL | c10-asr − FlyDSL | -3.677 | 15.791 | -2.740 (-2.793 to -2.734) |  |
| FlyDSL nb7 | FlyDSL | c10-asr − FlyDSL | -3.660 | 15.987 | -2.938 (-2.967 to -2.936) |  |
| FlyDSL frozen_best | FlyDSL | c10-asr − FlyDSL | — | 15.799 | -2.768 (-2.796 to -2.759) |  |
| FlyDSL flydsl | FlyDSL | c10-asr − FlyDSL | -3.649 | 15.938 | -2.891 (-2.939 to -2.887) |  |
| FlyDSL best per invocation | FlyDSL | c10-asr − FlyDSL | -3.649 | 15.791 | -2.740 (-2.768 to -2.734) |  |

48 slots; maximum identical-copy difference 0.013 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `900af0299729fcbfe2adf326c3dc0e4e8c34fbda`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `c4-lrp` vs `c5-sp`: +0.033 → -0.025 µs.
- `nb5` vs `nb7`: +0.025 → -0.195 µs.
- `nb5` vs `flydsl`: +0.042 → -0.147 µs.

## M=1792 N=512 K=5120: rotgap-timex1-chain-m1792 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 26.138 | — |  |
| Previous final (`g0`) | hand-written assembly | prod | -12.965 | 13.073 | -13.045 (-13.128 to -12.982) |  |
| grouped-activation-prefetch (`g1`) | hand-written assembly | g0 | -0.391 | 12.675 | -0.392 (-0.418 to -0.383) |  |
| prefetch-lookahead retuned (`h2`) | hand-written assembly | g1 | +0.030 | 12.709 | +0.037 (+0.028 to +0.040) |  |
| FlyDSL f1 | FlyDSL | h2 − FlyDSL | -3.064 | 15.792 | -3.077 (-3.165 to -3.071) |  |
| FlyDSL frozen_best | FlyDSL | h2 − FlyDSL | — | 15.860 | -3.146 (-3.183 to -3.125) |  |
| FlyDSL flydsl | FlyDSL | h2 − FlyDSL | -3.213 | 15.970 | -3.260 (-3.304 to -3.255) |  |
| FlyDSL best per invocation | FlyDSL | h2 − FlyDSL | -3.064 | 15.792 | -3.077 (-3.165 to -3.071) |  |

35 slots; maximum identical-copy difference 0.012 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `b5132675431402f74d4608d1db008e4521165112`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1792 N=512 K=5120: rotgap-times1-chain-m1792 (shared activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 24.575 | — |  |
| Previous final (`g0`) | hand-written assembly | prod | -12.732 | 11.882 | -12.683 (-12.724 to -12.680) |  |
| grouped-activation-prefetch (`g1`) | hand-written assembly | g0 | -0.021 | 11.859 | -0.023 (-0.028 to -0.020) |  |
| prefetch-lookahead retuned (`h2`) | hand-written assembly | g1 | -0.383 | 11.452 | -0.419 (-0.420 to -0.396) |  |
| FlyDSL f1 | FlyDSL | h2 − FlyDSL | -4.078 | 15.500 | -4.066 (-4.070 to -4.037) |  |
| FlyDSL frozen_best | FlyDSL | h2 − FlyDSL | — | 15.544 | -4.093 (-4.096 to -4.092) |  |
| FlyDSL flydsl | FlyDSL | h2 − FlyDSL | -4.082 | 15.522 | -4.081 (-4.101 to -4.071) |  |
| FlyDSL best per invocation | FlyDSL | h2 − FlyDSL | -4.078 | 15.500 | -4.066 (-4.070 to -4.037) |  |

72 slots; maximum identical-copy difference 0.011 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `b5132675431402f74d4608d1db008e4521165112`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `f1` vs `flydsl`: +0.001 → -0.014 µs.

## M=1792 N=512 K=5120: rotgap-times1-chain-m1792 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 26.018 | — |  |
| Previous final (`g0`) | hand-written assembly | prod | -12.732 | 13.017 | -13.001 (-13.071 to -12.987) |  |
| grouped-activation-prefetch (`g1`) | hand-written assembly | g0 | -0.021 | 12.623 | -0.394 (-0.403 to -0.386) |  |
| prefetch-lookahead retuned (`h2`) | hand-written assembly | g1 | -0.383 | 12.667 | +0.043 (+0.034 to +0.053) | YES |
| FlyDSL f1 | FlyDSL | h2 − FlyDSL | -4.078 | 15.740 | -3.072 (-3.084 to -3.057) |  |
| FlyDSL frozen_best | FlyDSL | h2 − FlyDSL | — | 15.770 | -3.093 (-3.132 to -3.089) |  |
| FlyDSL flydsl | FlyDSL | h2 − FlyDSL | -4.082 | 15.903 | -3.226 (-3.265 to -3.225) |  |
| FlyDSL best per invocation | FlyDSL | h2 − FlyDSL | -4.078 | 15.740 | -3.072 (-3.084 to -3.057) |  |

72 slots; maximum identical-copy difference 0.009 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `b5132675431402f74d4608d1db008e4521165112`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `g1` vs `h2`: +0.383 → -0.043 µs.
- `f1` vs `flydsl`: +0.001 → -0.168 µs.

## M=1792 N=512 K=5120: widerow-JM-fwd (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 26.034 | — |  |
| Previous rotgap final (`h2`) | hand-written assembly | prod | -13.356 | 12.711 | -13.335 (-13.384 to -13.298) |  |
| AIHPBLAS-5999-compact-scales (`h2c`) | hand-written assembly | h2 | -0.084 | 12.612 | -0.095 (-0.099 to -0.088) |  |
| FlyDSL fa | FlyDSL | h2c − FlyDSL | -3.165 | 15.794 | -3.173 (-3.210 to -3.155) |  |
| FlyDSL fb | FlyDSL | h2c − FlyDSL | -3.219 | 15.852 | -3.231 (-3.244 to -3.225) |  |
| FlyDSL flydsl | FlyDSL | h2c − FlyDSL | -3.336 | 15.971 | -3.359 (-3.359 to -3.355) |  |
| FlyDSL best per invocation | FlyDSL | h2c − FlyDSL | -3.165 | 15.794 | -3.173 (-3.210 to -3.155) |  |

35 slots; maximum identical-copy difference 0.005 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `72efc2640f2b61553cb3b8b28cb0002cdb8745f4`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=4096 N=512 K=1280: m4096mid-f1-512 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 12.264 | — |  |
| Hand-written base (`n1`) | hand-written assembly | prod | -3.365 | 8.753 | -3.510 (-3.572 to -3.452) |  |
| all-cu-tile (`n2`) | hand-written assembly | n1 | -1.720 | 7.131 | -1.622 (-1.677 to -1.563) |  |
| entry-fill (`n3`) | hand-written assembly | n2 | -0.140 | 6.909 | -0.222 (-0.229 to -0.209) |  |
| output-store-hint (`n4`) | hand-written assembly | n3 | -0.558 | 6.522 | -0.388 (-0.409 to -0.367) |  |
| prefetch-lookahead (`n5`) | hand-written assembly | n4 | -0.071 | 6.432 | -0.090 (-0.092 to -0.090) |  |
| tail-overlap (`n6`) | hand-written assembly | n5 | -0.087 | 6.371 | -0.056 (-0.063 to -0.056) |  |
| Without weight-sharing-xcd-map (`lo_map`) | hand-written assembly | n6 | +6.428 | 12.803 | +6.421 (+6.406 to +6.437) |  |
| Without kernarg-preload-loads (`lo_kpl`) | hand-written assembly | n6 | +0.189 | 6.574 | +0.205 (+0.203 to +0.216) |  |
| Without tail-overlap (`lo_tail`) | hand-written assembly | n6 | +0.044 | 6.433 | +0.054 (+0.051 to +0.064) |  |
| Plain output stores (`lo_st`) | hand-written assembly | n6 | +0.358 | 6.662 | +0.291 (+0.260 to +0.293) |  |
| Previous prefetch-lookahead (`lo_d`) | hand-written assembly | n6 | +0.097 | 6.474 | +0.101 (+0.100 to +0.106) |  |
| Without entry-fill (`lo_ef`) | hand-written assembly | n6 | +0.429 | 6.777 | +0.399 (+0.395 to +0.417) |  |
| FlyDSL fs0 | FlyDSL | n6 − FlyDSL | -2.154 | 8.504 | -2.122 (-2.139 to -2.121) |  |
| FlyDSL fs1 | FlyDSL | n6 − FlyDSL | -2.235 | 8.574 | -2.205 (-2.208 to -2.187) |  |
| FlyDSL fs2 | FlyDSL | n6 − FlyDSL | -2.355 | 8.699 | -2.327 (-2.331 to -2.315) |  |
| FlyDSL fs3 | FlyDSL | n6 − FlyDSL | -2.223 | 8.576 | -2.194 (-2.207 to -2.191) |  |
| FlyDSL fs4 | FlyDSL | n6 − FlyDSL | -3.170 | 9.365 | -2.996 (-3.183 to -2.943) |  |
| FlyDSL fs5 | FlyDSL | n6 − FlyDSL | -2.879 | 9.232 | -2.851 (-2.873 to -2.850) |  |
| FlyDSL fs6 | FlyDSL | n6 − FlyDSL | -2.384 | 8.729 | -2.350 (-2.358 to -2.344) |  |
| FlyDSL fs7 | FlyDSL | n6 − FlyDSL | -2.225 | 8.603 | -2.235 (-2.385 to -2.212) |  |
| FlyDSL wb0 | FlyDSL | n6 − FlyDSL | -2.089 | 8.437 | -2.060 (-2.069 to -2.055) |  |
| FlyDSL flydsl | FlyDSL | n6 − FlyDSL | -2.032 | 8.370 | -2.001 (-2.007 to -1.987) |  |
| FlyDSL best per invocation | FlyDSL | n6 − FlyDSL | -2.032 | 8.370 | -2.001 (-2.007 to -1.987) |  |

69 slots; maximum identical-copy difference 0.080 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `f6362a77562178e0c3b421748f7cf8e492ba9dc7`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs1` vs `fs3`: +0.012 → -0.002 µs (within copy spread).
- `fs1` vs `fs7`: +0.003 → -0.029 µs (within copy spread).
- `fs3` vs `fs7`: +0.001 → -0.027 µs (within copy spread).

## M=4096 N=2048 K=1280: m4096mid-f1-2048 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 21.538 | — |  |
| Coverage emitter (`e8nt`) | hand-written assembly | prod | -1.838 | 19.687 | -1.868 (-1.953 to -1.851) |  |
| FlyDSL tile base (`m2`) | hand-written assembly | e8nt | +1.224 | 21.063 | +1.369 (+1.360 to +1.507) |  |
| weight-sharing-xcd-map (`m3`) | hand-written assembly | m2 | -2.488 | 18.417 | -2.646 (-2.689 to -2.633) |  |
| output-store-hint (`m4`) | hand-written assembly | m3 | -1.431 | 16.997 | -1.406 (-1.426 to -1.404) |  |
| prefetch-lookahead (`m5`) | hand-written assembly | m4 | -0.444 | 16.567 | -0.433 (-0.443 to -0.421) |  |
| nontemporal-weights removed (`m6`) | hand-written assembly | m5 | -0.426 | 16.152 | -0.416 (-0.423 to -0.402) |  |
| tail-overlap (`m7`) | hand-written assembly | m6 | -0.611 | 15.611 | -0.554 (-0.591 to -0.506) |  |
| Without weight-sharing-xcd-map (`lo_map`) | hand-written assembly | m7 | +0.894 | 16.525 | +0.914 (+0.847 to +0.998) |  |
| Without kernarg-preload-loads (`lo_kpl`) | hand-written assembly | m7 | +0.143 | 15.736 | +0.125 (+0.071 to +0.201) |  |
| Without tail-overlap (`lo_tail`) | hand-written assembly | m7 | +0.620 | 16.158 | +0.561 (+0.504 to +0.608) |  |
| Plain output stores (`lo_st`) | hand-written assembly | m7 | +1.667 | 17.299 | +1.698 (+1.652 to +1.708) |  |
| Previous prefetch-lookahead (`lo_d`) | hand-written assembly | m7 | +0.125 | 15.730 | +0.155 (+0.042 to +0.180) |  |
| nt weights restored (`lo_wnt`) | hand-written assembly | m7 | +0.343 | 15.946 | +0.352 (+0.300 to +0.415) |  |
| FlyDSL fs0 | FlyDSL | m7 − FlyDSL | -4.055 | 19.601 | -4.008 (-4.051 to -3.982) |  |
| FlyDSL fs2 | FlyDSL | m7 − FlyDSL | -4.145 | 19.734 | -4.112 (-4.217 to -4.088) |  |
| FlyDSL fs3 | FlyDSL | m7 − FlyDSL | -3.588 | 19.271 | -3.660 (-3.737 to -3.535) |  |
| FlyDSL fs4 | FlyDSL | m7 − FlyDSL | -6.252 | 21.985 | -6.389 (-6.392 to -6.339) |  |
| FlyDSL fs5 | FlyDSL | m7 − FlyDSL | -3.262 | 18.893 | -3.316 (-3.343 to -3.232) |  |
| FlyDSL fs7 | FlyDSL | m7 − FlyDSL | -4.435 | 19.977 | -4.373 (-4.424 to -4.365) |  |
| FlyDSL wb3 | FlyDSL | m7 − FlyDSL | -4.013 | 19.626 | -4.037 (-4.076 to -3.930) |  |
| FlyDSL wb7 | FlyDSL | m7 − FlyDSL | -3.533 | 19.145 | -3.552 (-3.594 to -3.413) |  |
| FlyDSL flydsl | FlyDSL | m7 − FlyDSL | -3.490 | 19.180 | -3.568 (-3.655 to -3.401) |  |
| FlyDSL best per invocation | FlyDSL | m7 − FlyDSL | -3.262 | 18.893 | -3.316 (-3.343 to -3.232) |  |

52 slots; maximum identical-copy difference 0.013 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `f6362a77562178e0c3b421748f7cf8e492ba9dc7`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `e8nt` vs `fs2`: +0.002 → -0.080 µs.
- `fs0` vs `wb3`: +0.034 → -0.025 µs.
- `wb7` vs `flydsl`: +0.043 → -0.016 µs.

## M=1152 N=2048 K=5120: n2048b-final1 (shared activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | hand-patched assembly | — | — | 28.873 | — |  |
| tuned-kernels (`tuned`) | hand-patched assembly | prod | -3.218 | 25.659 | -3.214 (-3.232 to -3.174) |  |
| Prior wide-output-store final (`x4`) | hand-patched assembly; hazard fixed | tuned | — | 24.293 | -1.358 (-1.368 to -1.339) |  |
| direct-epilogue-entry (`d`) | hand-patched assembly; hazard fixed | x4 | — | 24.063 | -0.228 (-0.283 to -0.201) |  |
| whole-line-output-store (`ds`) | hand-patched assembly; hazard fixed | d | — | 23.646 | -0.418 (-0.495 to -0.359) |  |
| prefetch-lookahead (`e2t`) | hand-patched assembly; hazard fixed | ds | — | 22.420 | -1.231 (-1.252 to -1.148) |  |
| scale-preload (`e2d`) | hand-patched assembly; hazard fixed | e2t | — | 21.932 | -0.495 (-0.553 to -0.477) |  |
| lds-ring (`e3`) | hand-patched assembly; hazard fixed | e2d | — | 21.876 | -0.029 (-0.056 to -0.016) |  |
| specialized-prologue (`e3ws`) | hand-patched assembly; hazard fixed | e3 | — | 20.789 | -1.121 (-1.139 to -1.082) |  |
| FlyDSL frozen_best | FlyDSL | e3ws − FlyDSL | — | 23.782 | -2.993 (-3.029 to -2.825) |  |
| FlyDSL flydsl | FlyDSL | e3ws − FlyDSL | — | 23.798 | -3.004 (-3.022 to -2.927) |  |
| FlyDSL best per invocation | FlyDSL | e3ws − FlyDSL | — | 23.782 | -2.993 (-3.004 to -2.825) |  |

72 slots; maximum identical-copy difference 0.021 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `c5f326b18459055c8c005ab3ca3ec928380df650`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1152 N=2048 K=5120: n2048b-final1 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | hand-patched assembly | — | — | 33.052 | — |  |
| tuned-kernels (`tuned`) | hand-patched assembly | prod | -3.218 | 28.553 | -4.504 (-4.519 to -4.478) |  |
| Prior wide-output-store final (`x4`) | hand-patched assembly; hazard fixed | tuned | — | 27.257 | -1.289 (-1.297 to -1.289) |  |
| direct-epilogue-entry (`d`) | hand-patched assembly; hazard fixed | x4 | — | 26.806 | -0.457 (-0.462 to -0.442) |  |
| whole-line-output-store (`ds`) | hand-patched assembly; hazard fixed | d | — | 26.442 | -0.368 (-0.373 to -0.345) |  |
| prefetch-lookahead (`e2t`) | hand-patched assembly; hazard fixed | ds | — | 24.139 | -2.321 (-2.450 to -2.280) |  |
| scale-preload (`e2d`) | hand-patched assembly; hazard fixed | e2t | — | 23.919 | -0.222 (-0.299 to -0.177) |  |
| lds-ring (`e3`) | hand-patched assembly; hazard fixed | e2d | — | 23.735 | -0.184 (-0.205 to -0.183) |  |
| specialized-prologue (`e3ws`) | hand-patched assembly; hazard fixed | e3 | — | 22.852 | -0.823 (-0.883 to -0.748) |  |
| FlyDSL frozen_best | FlyDSL | e3ws − FlyDSL | — | 24.583 | -1.733 (-1.772 to -1.730) |  |
| FlyDSL flydsl | FlyDSL | e3ws − FlyDSL | — | 24.714 | -1.835 (-1.862 to -1.791) |  |
| FlyDSL best per invocation | FlyDSL | e3ws − FlyDSL | — | 24.583 | -1.733 (-1.772 to -1.730) |  |

72 slots; maximum identical-copy difference 0.015 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `c5f326b18459055c8c005ab3ca3ec928380df650`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1152 N=2048 K=5120: rotgap-timex1-chain-n2048 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | hand-patched assembly | — | — | 33.090 | — |  |
| Previous final (`b0`) | hand-patched assembly | prod | -10.040 | 22.819 | -10.271 (-10.282 to -10.248) |  |
| grouped-activation-prefetch (`b2`) | hand-patched assembly | b0 | -0.011 | 22.758 | -0.091 (-0.097 to -0.020) |  |
| copy-issue-order (`c7`) | hand-patched assembly | b2 | -0.492 | 22.247 | -0.512 (-0.515 to -0.474) |  |
| FlyDSL frozen_best | FlyDSL | c7 − FlyDSL | — | 24.504 | -2.253 (-2.256 to -2.143) |  |
| FlyDSL flydsl | FlyDSL | c7 − FlyDSL | -2.453 | 24.529 | -2.267 (-2.286 to -2.244) |  |
| FlyDSL best per invocation | FlyDSL | c7 − FlyDSL | -2.453 | 24.504 | -2.244 (-2.256 to -2.143) |  |

25 slots; maximum identical-copy difference 0.075 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `b5132675431402f74d4608d1db008e4521165112`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1152 N=2048 K=5120: rotgap-times1-chain-n2048 (shared activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | hand-patched assembly | — | — | 28.876 | — |  |
| Previous final (`b0`) | hand-patched assembly | prod | -7.967 | 20.757 | -8.136 (-8.143 to -8.081) |  |
| grouped-activation-prefetch (`b2`) | hand-patched assembly | b0 | -0.032 | 20.806 | +0.033 (+0.032 to +0.072) | YES (within copy spread) |
| copy-issue-order (`c7`) | hand-patched assembly | b2 | +0.013 | 20.797 | -0.011 (-0.014 to -0.009) | YES (within copy spread) |
| FlyDSL frozen_best | FlyDSL | c7 − FlyDSL | — | 23.693 | -2.896 (-2.918 to -2.892) |  |
| FlyDSL flydsl | FlyDSL | c7 − FlyDSL | -3.007 | 23.732 | -2.930 (-2.954 to -2.916) |  |
| FlyDSL best per invocation | FlyDSL | c7 − FlyDSL | -3.007 | 23.693 | -2.896 (-2.918 to -2.892) |  |

72 slots; maximum identical-copy difference 0.041 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `b5132675431402f74d4608d1db008e4521165112`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `b0` vs `b2`: +0.032 → -0.033 µs (within copy spread).
- `b2` vs `c7`: -0.013 → +0.011 µs (within copy spread).

## M=1152 N=2048 K=5120: rotgap-times1-chain-n2048 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | hand-patched assembly | — | — | 33.048 | — |  |
| Previous final (`b0`) | hand-patched assembly | prod | -7.967 | 22.845 | -10.201 (-10.206 to -10.196) |  |
| grouped-activation-prefetch (`b2`) | hand-patched assembly | b0 | -0.032 | 22.803 | -0.066 (-0.108 to -0.042) |  |
| copy-issue-order (`c7`) | hand-patched assembly | b2 | +0.013 | 22.302 | -0.482 (-0.515 to -0.459) | YES |
| FlyDSL frozen_best | FlyDSL | c7 − FlyDSL | — | 24.534 | -2.233 (-2.284 to -2.189) |  |
| FlyDSL flydsl | FlyDSL | c7 − FlyDSL | -3.007 | 24.520 | -2.218 (-2.338 to -2.156) |  |
| FlyDSL best per invocation | FlyDSL | c7 − FlyDSL | -3.007 | 24.520 | -2.218 (-2.284 to -2.156) |  |

72 slots; maximum identical-copy difference 0.044 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `b5132675431402f74d4608d1db008e4521165112`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `b0` vs `c7`: -0.006 → +0.568 µs.
- `b2` vs `c7`: -0.013 → +0.482 µs.

## M=1152 N=2048 K=5120: widerow-JN-fwd (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 33.140 | — |  |
| Previous rotgap final (`c7`) | hand-written assembly | prod | -10.640 | 23.486 | -9.682 (-9.883 to -9.620) |  |
| wide-row-activation-copies (`w1`) | hand-written assembly | c7 | -0.277 | 23.149 | -0.314 (-0.337 to -0.212) |  |
| copy-issue-order (`w1f`) | hand-written assembly | w1 | -0.234 | 22.874 | -0.257 (-0.276 to -0.245) |  |
| AIHPBLAS-5999-compact-scales (`w1fc`) | hand-written assembly | w1f | -0.311 | 22.595 | -0.279 (-0.294 to -0.267) |  |
| Without wide-row-activation-copies (`lo1`) | hand-written assembly | w1fc | +0.380 | 22.964 | +0.369 (+0.315 to +0.380) |  |
| Without copy-issue-order (`lo2`) | hand-written assembly | w1fc | +0.300 | 22.899 | +0.315 (+0.244 to +0.322) |  |
| FlyDSL fa | FlyDSL | w1fc − FlyDSL | -3.205 | 25.937 | -3.342 (-3.543 to -3.263) |  |
| FlyDSL fb | FlyDSL | w1fc − FlyDSL | -3.029 | 25.832 | -3.223 (-3.338 to -3.171) |  |
| FlyDSL flydsl | FlyDSL | w1fc − FlyDSL | -2.962 | 26.010 | -3.471 (-3.491 to -3.355) |  |
| FlyDSL best per invocation | FlyDSL | w1fc − FlyDSL | -2.909 | 25.832 | -3.223 (-3.338 to -3.171) |  |

25 slots; maximum identical-copy difference 0.109 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `72efc2640f2b61553cb3b8b28cb0002cdb8745f4`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `w1f` vs `lo2`: +0.011 → -0.037 µs (within copy spread).
- `fa` vs `flydsl`: +0.243 → -0.092 µs (within copy spread).
- `fb` vs `flydsl`: +0.110 → -0.153 µs.

## M=5120 N=512 K=2048: widerow-FA-fwd (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 17.281 | — |  |
| Previous coverage final (`a0`) | hand-written assembly | prod | -6.008 | 11.431 | -5.866 (-5.891 to -5.815) |  |
| output-store-hint (`ax1`) | hand-written assembly | a0 | -0.317 | 11.050 | -0.381 (-0.385 to -0.363) |  |
| tail-overlap (`ax2`) | hand-written assembly | ax1 | -0.175 | 10.843 | -0.198 (-0.215 to -0.180) |  |
| AIHPBLAS-5999-compact-scales (`ax3`) | hand-written assembly | ax2 | -0.059 | 10.786 | -0.056 (-0.057 to -0.053) |  |
| wide-row-activation-copies + weight-refill-spread (`ax4`) | hand-written assembly | ax3 | -0.080 | 10.667 | -0.131 (-0.143 to -0.112) |  |
| Plain weight-load ablation (`la_nt`) | hand-written assembly | ax4 | +0.360 | 11.084 | +0.411 (+0.408 to +0.417) |  |
| Without tail-overlap (`la_tl`) | hand-written assembly | ax4 | +0.114 | 10.794 | +0.127 (+0.126 to +0.139) |  |
| Expanded-scale ablation (`la_cs`) | hand-written assembly | ax4 | +0.065 | 10.743 | +0.076 (+0.070 to +0.080) |  |
| FlyDSL fa | FlyDSL | ax4 − FlyDSL | -2.853 | 13.946 | -3.279 (-3.354 to -3.055) |  |
| FlyDSL fb | FlyDSL | ax4 − FlyDSL | -2.957 | 13.970 | -3.282 (-3.402 to -3.124) |  |
| FlyDSL fc | FlyDSL | ax4 − FlyDSL | -3.266 | 14.255 | -3.568 (-3.687 to -3.394) |  |
| FlyDSL flydsl | FlyDSL | ax4 − FlyDSL | -2.823 | 14.019 | -3.332 (-3.447 to -3.100) |  |
| FlyDSL best per invocation | FlyDSL | ax4 − FlyDSL | -2.823 | 13.946 | -3.279 (-3.282 to -3.055) |  |

36 slots; maximum identical-copy difference 0.016 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `72efc2640f2b61553cb3b8b28cb0002cdb8745f4`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `ax3` vs `la_tl`: -0.032 → +0.004 µs (within copy spread).
- `fa` vs `flydsl`: +0.058 → -0.044 µs.
- `fb` vs `flydsl`: +0.132 → -0.045 µs.

## M=8192 N=512 K=1280: widerow-FB-fwd (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 15.687 | — |  |
| Previous coverage final (`b0`) | hand-written assembly | prod | -5.295 | 10.352 | -5.331 (-5.379 to -5.305) |  |
| output-store-hint (`bx1`) | hand-written assembly | b0 | -0.687 | 9.819 | -0.537 (-0.568 to -0.459) |  |
| tail-overlap (`bx2`) | hand-written assembly | bx1 | -0.141 | 9.723 | -0.094 (-0.096 to -0.080) |  |
| AIHPBLAS-5999-compact-scales (`bx3`) | hand-written assembly | bx2 | -0.027 | 9.714 | -0.029 (-0.047 to -0.009) |  |
| wide-row-activation-copies (`bx4`) | hand-written assembly | bx3 | -0.109 | 9.649 | -0.052 (-0.065 to -0.045) |  |
| weight-refill-spread (`bx5`) | hand-written assembly | bx4 | +0.172 | 9.869 | +0.234 (+0.221 to +0.238) |  |
| prefetch-lookahead (`bx6`) | hand-written assembly | bx5 | -0.175 | 9.561 | -0.305 (-0.308 to -0.302) |  |
| Plain weight-load ablation (`lb_nt`) | hand-written assembly | bx6 | +0.576 | 10.152 | +0.591 (+0.573 to +0.596) |  |
| Without tail-overlap (`lb_tl`) | hand-written assembly | bx6 | +0.198 | 9.698 | +0.140 (+0.134 to +0.154) |  |
| Expanded-scale ablation (`lb_cs`) | hand-written assembly | bx6 | +0.060 | 9.577 | +0.021 (+0.016 to +0.030) |  |
| FlyDSL fa | FlyDSL | bx6 − FlyDSL | -3.166 | 13.619 | -4.074 (-4.126 to -3.913) |  |
| FlyDSL fb | FlyDSL | bx6 − FlyDSL | -3.326 | 13.845 | -4.203 (-4.511 to -4.103) |  |
| FlyDSL fc | FlyDSL | bx6 − FlyDSL | -3.521 | 13.634 | -4.027 (-4.073 to -4.009) |  |
| FlyDSL flydsl | FlyDSL | bx6 − FlyDSL | -3.524 | 13.659 | -4.075 (-4.100 to -4.017) |  |
| FlyDSL best per invocation | FlyDSL | bx6 − FlyDSL | -3.166 | 13.571 | -4.009 (-4.027 to -3.913) |  |

37 slots; maximum identical-copy difference 0.003 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `72efc2640f2b61553cb3b8b28cb0002cdb8745f4`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `bx1` vs `bx5`: +0.110 → -0.052 µs.
- `bx2` vs `lb_tl`: -0.056 → +0.017 µs.
- `bx4` vs `lb_cs`: -0.064 → +0.044 µs.
- `bx5` vs `lb_tl`: -0.027 → +0.162 µs.
- `fa` vs `fc`: -0.348 → +0.047 µs.
- `fb` vs `fc`: -0.169 → +0.194 µs.
- `fb` vs `flydsl`: -0.213 → +0.186 µs.

## M=5120 N=8192 K=2048: xcdbal-y4-1 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 117.634 | — |  |
| Prior bigload final (`new`) | hand-written assembly | prod | -16.531 | 102.038 | -16.468 (-16.575 to -11.271) |  |
| prefetch-across-persistent (uneven split) (`x256`) | hand-written assembly | new | -9.983 | 91.928 | -10.111 (-10.281 to -9.882) |  |
| dynamic-tile-queues (pipelined) (`pd256`) | hand-written assembly | x256 | +3.875 | 95.500 | +3.575 (+3.572 to +3.615) |  |
| FlyDSL fs0 | FlyDSL | x256 − FlyDSL | -20.392 | 112.233 | -20.306 (-20.378 to -20.305) |  |
| FlyDSL fs1 | FlyDSL | x256 − FlyDSL | -16.999 | 109.187 | -17.277 (-17.449 to -17.259) |  |
| FlyDSL fs2 | FlyDSL | x256 − FlyDSL | -20.351 | 112.497 | -20.427 (-20.654 to -20.290) |  |
| FlyDSL fs3 | FlyDSL | x256 − FlyDSL | -16.836 | 107.463 | -15.485 (-15.535 to -14.367) |  |
| FlyDSL fs4 | FlyDSL | x256 − FlyDSL | -16.993 | 109.308 | -17.380 (-17.505 to -17.261) |  |
| FlyDSL flydsl | FlyDSL | x256 − FlyDSL | -16.762 | 107.477 | -15.549 (-16.459 to -14.462) |  |
| FlyDSL best per invocation | FlyDSL | x256 − FlyDSL | -16.762 | 107.463 | -15.485 (-15.535 to -14.367) |  |

23 slots; maximum identical-copy difference 0.284 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `df1d19b239fd0f3cf6109596581e592bcbbb6959`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs2`: +0.043 → -0.049 µs (within copy spread).
- `fs1` vs `fs4`: +0.004 → -0.057 µs (within copy spread).
- `fs3` vs `flydsl`: +0.007 → -0.095 µs (within copy spread).

## M=4096 N=16384 K=1280: bigload-x1-16384_1280_4096 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 122.861 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -26.306 | 96.905 | -25.956 (-26.110 to -25.631) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -1.732 | 95.179 | -1.720 (-1.726 to -1.616) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -27.796 | 122.520 | -27.341 (-27.382 to -27.310) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -23.228 | 118.146 | -23.037 (-23.056 to -22.897) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -22.814 | 118.034 | -22.682 (-22.944 to -22.591) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -27.608 | 122.692 | -27.316 (-27.608 to -27.251) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -22.643 | 117.809 | -22.579 (-22.719 to -22.436) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -26.223 | 121.130 | -26.035 (-26.040 to -25.585) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -23.278 | 118.232 | -23.054 (-23.142 to -22.733) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -22.616 | 117.809 | -22.579 (-22.719 to -22.436) |  |

24 slots; maximum identical-copy difference 0.083 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs3`: +0.188 → -0.006 µs (within copy spread).
- `fs2` vs `fs4`: -0.003 → +0.155 µs.

## M=8192 N=16384 K=1280: bigload-x1-16384_1280_8192 (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 248.003 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -55.219 | 188.422 | -59.407 (-60.733 to -55.743) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -3.693 | 184.896 | -3.495 (-3.526 to -3.430) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -59.912 | 245.466 | -61.064 (-61.064 to -60.570) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -41.819 | 228.112 | -43.016 (-44.337 to -42.496) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -40.304 | 227.180 | -41.622 (-43.405 to -40.962) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -58.976 | 246.960 | -61.176 (-63.185 to -60.077) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -40.472 | 227.153 | -41.282 (-43.377 to -39.754) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -52.192 | 239.610 | -54.069 (-55.835 to -51.597) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -42.024 | 228.540 | -43.405 (-44.765 to -40.443) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -39.126 | 227.153 | -41.282 (-43.377 to -39.754) |  |

20 slots; maximum identical-copy difference 0.514 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `prod` vs `fs0`: -0.930 → +1.773 µs.
- `prod` vs `fs3`: -0.064 → +1.043 µs.
- `fs0` vs `fs3`: +0.936 → -0.112 µs (within copy spread).
- `fs1` vs `flydsl`: +0.162 → -0.389 µs (within copy spread).

## M=1792 N=16384 K=5120: bigload-x1-16384_5120_1792 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 164.597 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -21.281 | 143.115 | -21.482 (-21.780 to -20.458) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -2.049 | 142.309 | -0.806 (-0.839 to -0.220) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -18.518 | 160.537 | -18.769 (-18.911 to -16.350) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -18.307 | 160.405 | -18.675 (-18.933 to -16.218) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -18.312 | 160.567 | -18.258 (-18.966 to -16.583) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -36.698 | 181.588 | -39.455 (-40.383 to -37.401) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -18.872 | 160.901 | -18.984 (-19.689 to -16.714) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -36.643 | 181.164 | -37.760 (-40.309 to -37.186) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -18.478 | 160.495 | -18.186 (-19.194 to -16.515) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -18.307 | 160.405 | -18.186 (-18.911 to -16.218) |  |

7 slots; maximum identical-copy difference 1.428 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `flydsl`: +0.039 → -0.166 µs (within copy spread).
- `fs2` vs `flydsl`: -0.113 → +0.068 µs (within copy spread).

## M=25600 N=16384 K=6144: bigload-x1-16384_6144_25600 (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 2615.867 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -325.874 | 2239.151 | -369.717 (-376.716 to -352.163) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -8.315 | 2229.110 | -10.648 (-12.523 to -10.041) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -251.403 | 2478.351 | -251.960 (-256.002 to -249.241) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -252.501 | 2477.774 | -253.718 (-255.905 to -248.665) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -250.672 | 2481.668 | -253.732 (-255.585 to -252.559) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -393.740 | 2618.491 | -399.167 (-424.546 to -389.382) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -258.907 | 2489.912 | -260.803 (-261.308 to -256.577) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -392.290 | 2617.946 | -391.895 (-400.596 to -388.837) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -249.734 | 2484.389 | -255.279 (-259.562 to -254.486) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -249.734 | 2477.774 | -251.960 (-254.486 to -248.665) |  |

3 slots; maximum identical-copy difference 4.807 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs1`: -0.757 → +0.097 µs (within copy spread).
- `fs0` vs `fs2`: +0.731 → -1.771 µs (within copy spread).
- `fs0` vs `flydsl`: +1.669 → -6.038 µs.
- `fs1` vs `flydsl`: +0.132 → -5.844 µs.
- `fs2` vs `flydsl`: +0.938 → -2.720 µs (within copy spread).

## M=8192 N=2048 K=1280: bigload-x1-2048_1280_8192 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 33.238 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -6.576 | 26.599 | -6.667 (-6.685 to -6.591) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -0.422 | 26.187 | -0.376 (-0.460 to -0.321) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -4.907 | 31.145 | -4.938 (-4.958 to -4.938) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -4.855 | 31.176 | -4.970 (-4.989 to -4.945) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -4.907 | 31.225 | -5.001 (-5.048 to -4.973) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -4.730 | 30.898 | -4.769 (-4.876 to -4.672) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -4.987 | 31.217 | -5.030 (-5.044 to -5.014) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -4.817 | 31.119 | -4.990 (-5.031 to -4.859) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -4.829 | 31.131 | -5.003 (-5.074 to -4.831) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -4.730 | 30.898 | -4.769 (-4.876 to -4.672) |  |

46 slots; maximum identical-copy difference 0.057 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs1`: +0.004 → -0.032 µs (within copy spread).
- `fs0` vs `f1x0`: +0.083 → -0.053 µs (within copy spread).
- `fs0` vs `flydsl`: +0.078 → -0.065 µs.
- `fs1` vs `f1x0`: +0.038 → -0.046 µs (within copy spread).
- `fs1` vs `flydsl`: +0.025 → -0.058 µs.
- `fs2` vs `f1x0`: +0.090 → -0.017 µs (within copy spread).
- `fs2` vs `flydsl`: +0.077 → -0.029 µs (within copy spread).
- `f1x0` vs `flydsl`: +0.021 → -0.012 µs (within copy spread).

## M=5120 N=2048 K=2048: bigload-x1-2048_2048_5120 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 31.712 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -4.211 | 27.642 | -4.138 (-4.147 to -4.045) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -0.397 | 27.223 | -0.419 (-0.455 to -0.308) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -6.224 | 33.768 | -6.552 (-6.577 to -6.365) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -6.744 | 34.186 | -7.075 (-7.075 to -6.721) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -6.067 | 33.560 | -6.305 (-6.336 to -6.243) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -21.035 | 48.358 | -21.154 (-21.248 to -20.955) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -7.499 | 34.993 | -7.707 (-7.849 to -7.591) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -4.739 | 31.976 | -4.752 (-4.762 to -4.603) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -6.429 | 33.902 | -6.678 (-6.727 to -6.513) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -4.739 | 31.976 | -4.752 (-4.762 to -4.603) |  |

41 slots; maximum identical-copy difference 0.023 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=25600 N=2048 K=6144: bigload-x1-2048_6144_25600 (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 384.819 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -58.658 | 331.524 | -53.590 (-56.814 to -50.719) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -1.542 | 328.788 | -0.990 (-2.736 to -0.509) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -44.337 | 368.406 | -39.618 (-41.113 to -36.335) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -44.845 | 367.650 | -40.154 (-40.694 to -36.552) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -44.616 | 367.809 | -39.474 (-40.313 to -36.524) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -32.925 | 355.889 | -27.542 (-27.768 to -24.908) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -34.304 | 358.387 | -29.845 (-30.109 to -27.406) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -45.643 | 367.823 | -39.495 (-42.047 to -36.842) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -44.718 | 367.855 | -39.871 (-41.421 to -36.874) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -32.925 | 355.889 | -27.542 (-27.768 to -24.908) |  |

4 slots; maximum identical-copy difference 1.692 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs1` vs `fs2`: -0.169 → +0.028 µs (within copy spread).
- `f1x0` vs `flydsl`: +0.071 → -0.032 µs (within copy spread).

## M=4096 N=8192 K=1280: bigload-x1-8192_1280_4096 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 62.731 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -13.008 | 49.817 | -12.915 (-12.930 to -12.899) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -0.601 | 49.215 | -0.543 (-0.602 to -0.471) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -13.035 | 61.925 | -12.750 (-12.785 to -12.710) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -12.702 | 61.665 | -12.450 (-12.463 to -12.440) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -12.277 | 61.365 | -12.151 (-12.201 to -12.068) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -13.036 | 62.011 | -12.811 (-12.827 to -12.652) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -12.690 | 61.615 | -12.327 (-12.493 to -12.284) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -12.519 | 61.390 | -12.268 (-12.433 to -11.925) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -12.255 | 61.332 | -12.210 (-12.232 to -11.811) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -12.255 | 61.323 | -12.151 (-12.201 to -11.811) |  |

40 slots; maximum identical-copy difference 0.049 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs1` vs `fs4`: -0.037 → +0.123 µs.

## M=5120 N=8192 K=2048: bigload-x1-8192_2048_5120 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 113.241 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -16.091 | 102.392 | -10.880 (-15.946 to -5.637) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -0.412 | 101.831 | -0.531 (-0.712 to -0.472) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -10.557 | 111.907 | -10.077 (-10.222 to -9.958) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -7.035 | 108.931 | -7.013 (-7.267 to -6.756) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -10.319 | 112.055 | -10.196 (-10.225 to -9.891) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -6.841 | 106.031 | -4.269 (-4.294 to -3.857) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -7.119 | 108.001 | -6.321 (-7.268 to -5.586) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -10.841 | 109.185 | -7.505 (-11.147 to -3.551) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -6.755 | 106.277 | -4.447 (-5.636 to -3.698) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -6.750 | 105.974 | -4.269 (-4.294 to -3.551) |  |

23 slots; maximum identical-copy difference 0.240 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `f1x0`: -0.346 → +2.717 µs.
- `fs1` vs `fs4`: -0.084 → +0.946 µs.
- `fs2` vs `f1x0`: -0.550 → +2.691 µs.
- `fs3` vs `flydsl`: +0.086 → -0.178 µs (within copy spread).

## M=1792 N=8192 K=5120: bigload-x1-8192_5120_1792 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 84.314 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -10.085 | 74.861 | -9.479 (-9.583 to -8.549) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | +0.367 | 74.732 | -0.129 (-0.321 to -0.099) | YES |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -8.033 | 82.434 | -7.728 (-7.804 to -7.697) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -7.860 | 82.484 | -7.818 (-7.826 to -7.716) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -7.814 | 82.556 | -7.825 (-7.890 to -7.691) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -15.780 | 92.013 | -17.346 (-17.635 to -16.768) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -7.475 | 82.258 | -7.588 (-7.592 to -7.512) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -16.277 | 91.658 | -16.921 (-17.180 to -16.553) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -7.658 | 82.420 | -7.683 (-7.874 to -7.666) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -7.475 | 82.258 | -7.588 (-7.592 to -7.512) |  |

12 slots; maximum identical-copy difference 0.066 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `base` vs `new`: -0.367 → +0.129 µs.
- `fs0` vs `fs2`: +0.048 → -0.021 µs (within copy spread).
- `fs3` vs `f1x0`: -0.497 → +0.216 µs.

## M=25600 N=8192 K=6144: bigload-x1-8192_6144_25600 (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 1298.326 | — |  |
| Prior emitter final (`base`) | hand-written assembly | prod | -126.948 | 1170.128 | -128.198 (-132.260 to -124.077) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`new`) | hand-written assembly | base | -6.653 | 1163.566 | -6.562 (-7.121 to -6.308) |  |
| FlyDSL fs0 | FlyDSL | new − FlyDSL | -95.245 | 1262.647 | -101.932 (-104.948 to -99.082) |  |
| FlyDSL fs1 | FlyDSL | new − FlyDSL | -101.066 | 1264.360 | -101.355 (-104.421 to -100.794) |  |
| FlyDSL fs2 | FlyDSL | new − FlyDSL | -100.822 | 1263.933 | -102.360 (-102.804 to -100.367) |  |
| FlyDSL fs3 | FlyDSL | new − FlyDSL | -159.956 | 1333.655 | -167.917 (-170.089 to -164.963) |  |
| FlyDSL fs4 | FlyDSL | new − FlyDSL | -100.074 | 1268.529 | -102.896 (-104.964 to -101.837) |  |
| FlyDSL f1x0 | FlyDSL | new − FlyDSL | -161.055 | 1332.621 | -167.883 (-169.055 to -164.697) |  |
| FlyDSL flydsl | FlyDSL | new − FlyDSL | -100.130 | 1268.653 | -101.606 (-107.077 to -101.437) |  |
| FlyDSL best per invocation | FlyDSL | new − FlyDSL | -95.245 | 1262.647 | -101.355 (-101.606 to -99.082) |  |

3 slots; maximum identical-copy difference 1.702 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `d898e85f63101959d512e584a77739e4d2d9fd09`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `flydsl`: -4.763 → +0.326 µs (within copy spread).
- `fs1` vs `fs4`: +0.992 → -0.481 µs (within copy spread).
- `fs1` vs `flydsl`: +0.936 → -0.082 µs (within copy spread).
- `fs2` vs `fs4`: +0.748 → -0.092 µs (within copy spread).
- `fs3` vs `f1x0`: -0.351 → +0.266 µs (within copy spread).
- `fs4` vs `flydsl`: -0.056 → +0.400 µs (within copy spread).

## M=8192 N=16384 K=1280: bigstore-xa1 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 240.899 | — |  |
| Coverage final (`cov`) | hand-written assembly | prod | -39.833 | 202.731 | -38.168 (-39.791 to -37.418) |  |
| k-order-snake (`snk`) | hand-written assembly | cov | -12.147 | 190.582 | -11.879 (-12.150 to -11.854) |  |
| burst-store-writeback / plain stores (`snkp`) | hand-written assembly | snk | +0.680 | 191.361 | +0.779 (+0.758 to +0.779) |  |
| FlyDSL fs0 | FlyDSL | snkp − FlyDSL | -49.960 | 242.793 | -51.131 (-51.432 to -49.652) |  |
| FlyDSL fs1 | FlyDSL | snkp − FlyDSL | -32.077 | 225.363 | -33.801 (-34.002 to -33.799) |  |
| FlyDSL fs2 | FlyDSL | snkp − FlyDSL | -30.372 | 224.000 | -32.030 (-33.110 to -31.787) |  |
| FlyDSL fs3 | FlyDSL | snkp − FlyDSL | -48.103 | 243.158 | -51.209 (-52.267 to -48.919) |  |
| FlyDSL fs4 | FlyDSL | snkp − FlyDSL | -30.324 | 223.744 | -32.307 (-32.854 to -30.650) |  |
| FlyDSL f1x0 | FlyDSL | snkp − FlyDSL | -41.863 | 234.414 | -42.444 (-44.227 to -41.811) |  |
| FlyDSL flydsl | FlyDSL | snkp − FlyDSL | -33.764 | 225.044 | -33.804 (-34.154 to -32.088) |  |
| FlyDSL best per invocation | FlyDSL | snkp − FlyDSL | -30.324 | 223.744 | -32.030 (-32.854 to -30.650) |  |

20 slots; maximum identical-copy difference 0.173 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `574c5f147790b69d8f1292549265f05567685e6c`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `prod` vs `fs0`: +1.027 → -1.893 µs.
- `prod` vs `fs3`: +3.553 → -1.355 µs.
- `fs0` vs `fs3`: +2.526 → -0.077 µs (within copy spread).

## M=4096 N=8192 K=1280: bigstore-xb1 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 62.823 | — |  |
| Coverage final (`cov`) | hand-written assembly | prod | -12.377 | 50.452 | -12.228 (-12.371 to -12.173) |  |
| k-order-snake (`snk`) | hand-written assembly | cov | -0.382 | 50.214 | -0.237 (-0.301 to -0.166) |  |
| burst-store-writeback / plain stores (`snkp`) | hand-written assembly | snk | -0.207 | 49.751 | -0.463 (-0.470 to -0.437) |  |
| FlyDSL fs0 | FlyDSL | snkp − FlyDSL | -12.378 | 61.982 | -12.222 (-12.239 to -12.108) |  |
| FlyDSL fs1 | FlyDSL | snkp − FlyDSL | -12.013 | 61.773 | -11.975 (-12.022 to -11.935) |  |
| FlyDSL fs2 | FlyDSL | snkp − FlyDSL | -11.591 | 61.304 | -11.521 (-11.561 to -11.501) |  |
| FlyDSL fs3 | FlyDSL | snkp − FlyDSL | -12.392 | 61.986 | -12.117 (-12.243 to -12.086) |  |
| FlyDSL fs4 | FlyDSL | snkp − FlyDSL | -12.077 | 61.688 | -11.937 (-11.971 to -11.712) |  |
| FlyDSL f1x0 | FlyDSL | snkp − FlyDSL | -11.801 | 61.387 | -11.617 (-11.829 to -11.474) |  |
| FlyDSL flydsl | FlyDSL | snkp − FlyDSL | -11.523 | 61.357 | -11.606 (-11.616 to -11.370) |  |
| FlyDSL best per invocation | FlyDSL | snkp − FlyDSL | -11.523 | 61.282 | -11.521 (-11.561 to -11.370) |  |

40 slots; maximum identical-copy difference 0.075 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `574c5f147790b69d8f1292549265f05567685e6c`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs3`: -0.014 → +0.022 µs (within copy spread).
- `fs1` vs `fs4`: -0.009 → +0.085 µs.
- `fs2` vs `flydsl`: +0.068 → -0.054 µs (within copy spread).

## M=4096 N=16384 K=1280: bigstore-xc1 (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 123.151 | — |  |
| Coverage final (`cov`) | hand-written assembly | prod | -19.018 | 104.172 | -18.819 (-19.199 to -18.761) |  |
| k-order-snake (`snk`) | hand-written assembly | cov | -4.667 | 99.616 | -4.422 (-4.775 to -4.395) |  |
| burst-store-writeback / plain stores (`snkp`) | hand-written assembly | snk | -0.329 | 99.434 | -0.088 (-0.379 to -0.044) |  |
| FlyDSL fs0 | FlyDSL | snkp − FlyDSL | -24.061 | 122.822 | -23.333 (-23.388 to -23.133) |  |
| FlyDSL fs1 | FlyDSL | snkp − FlyDSL | -19.551 | 118.348 | -18.949 (-18.988 to -18.760) |  |
| FlyDSL fs2 | FlyDSL | snkp − FlyDSL | -19.156 | 117.847 | -18.317 (-18.554 to -18.275) |  |
| FlyDSL fs3 | FlyDSL | snkp − FlyDSL | -24.107 | 122.792 | -23.302 (-23.358 to -23.291) |  |
| FlyDSL fs4 | FlyDSL | snkp − FlyDSL | -19.022 | 117.871 | -18.472 (-18.561 to -18.164) |  |
| FlyDSL f1x0 | FlyDSL | snkp − FlyDSL | -22.312 | 121.316 | -21.918 (-21.983 to -21.323) |  |
| FlyDSL flydsl | FlyDSL | snkp − FlyDSL | -19.631 | 118.391 | -18.956 (-19.005 to -18.437) |  |
| FlyDSL best per invocation | FlyDSL | snkp − FlyDSL | -19.022 | 117.736 | -18.317 (-18.554 to -18.164) |  |

24 slots; maximum identical-copy difference 0.128 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `574c5f147790b69d8f1292549265f05567685e6c`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `prod` vs `fs0`: -0.159 → +0.246 µs.
- `prod` vs `fs3`: -0.063 → +0.288 µs.
- `fs1` vs `flydsl`: -0.080 → +0.031 µs (within copy spread).

## M=1792 N=16384 K=5120: bigstore-xd-fwd (full activations; GPU 5)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 164.805 | — |  |
| Coverage final (`cov`) | hand-written assembly | prod | -17.192 | 146.236 | -18.479 (-18.672 to -18.171) |  |
| output-store-hint (sc1) (`s1`) | hand-written assembly | cov | -4.836 | 144.701 | -1.535 (-2.423 to +0.443) |  |
| FlyDSL fs0 | FlyDSL | s1 − FlyDSL | -17.866 | 160.568 | -16.404 (-16.584 to -14.124) |  |
| FlyDSL fs1 | FlyDSL | s1 − FlyDSL | -17.684 | 160.804 | -16.343 (-16.804 to -14.360) |  |
| FlyDSL fs2 | FlyDSL | s1 − FlyDSL | -17.598 | 161.030 | -16.340 (-17.127 to -14.253) |  |
| FlyDSL fs3 | FlyDSL | s1 − FlyDSL | -35.422 | 182.426 | -35.982 (-38.538 to -35.099) |  |
| FlyDSL fs4 | FlyDSL | s1 − FlyDSL | -18.504 | 161.122 | -16.421 (-16.889 to -15.120) |  |
| FlyDSL f1x0 | FlyDSL | s1 − FlyDSL | -35.777 | 182.211 | -35.767 (-37.552 to -33.498) |  |
| FlyDSL flydsl | FlyDSL | s1 − FlyDSL | -17.959 | 160.698 | -15.572 (-16.795 to -14.596) |  |
| FlyDSL best per invocation | FlyDSL | s1 − FlyDSL | -17.598 | 160.487 | -15.572 (-16.584 to -14.124) |  |

8 slots; maximum identical-copy difference 0.156 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `574c5f147790b69d8f1292549265f05567685e6c`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs1`: +0.182 → -0.220 µs.
- `fs0` vs `fs2`: +0.268 → -0.129 µs (within copy spread).
- `fs1` vs `flydsl`: -0.275 → +0.009 µs (within copy spread).
- `fs2` vs `flydsl`: -0.361 → +0.332 µs.
- `fs3` vs `f1x0`: -0.355 → +0.215 µs.

## M=1792 N=8192 K=5120: bigstore-xe-fwd (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 83.432 | — |  |
| Coverage final (`cov`) | hand-written assembly | prod | -8.943 | 73.929 | -9.430 (-9.502 to -9.153) |  |
| output-store-hint (sc1) (`s1`) | hand-written assembly | cov | -0.709 | 74.006 | +0.077 (+0.031 to +0.202) | YES |
| FlyDSL fs0 | FlyDSL | s1 − FlyDSL | -7.489 | 81.238 | -7.232 (-7.235 to -7.189) |  |
| FlyDSL fs1 | FlyDSL | s1 − FlyDSL | -7.614 | 81.225 | -7.224 (-7.239 to -7.218) |  |
| FlyDSL fs2 | FlyDSL | s1 − FlyDSL | -7.417 | 81.292 | -7.283 (-7.386 to -7.209) |  |
| FlyDSL fs3 | FlyDSL | s1 − FlyDSL | -15.373 | 88.532 | -14.526 (-14.535 to -14.389) |  |
| FlyDSL fs4 | FlyDSL | s1 − FlyDSL | -7.053 | 80.951 | -6.890 (-6.960 to -6.867) |  |
| FlyDSL f1x0 | FlyDSL | s1 − FlyDSL | -15.210 | 88.952 | -15.172 (-15.180 to -14.569) |  |
| FlyDSL flydsl | FlyDSL | s1 − FlyDSL | -7.368 | 81.244 | -7.346 (-7.465 to -7.122) |  |
| FlyDSL best per invocation | FlyDSL | s1 − FlyDSL | -7.053 | 80.951 | -6.890 (-6.960 to -6.867) |  |

12 slots; maximum identical-copy difference 0.067 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `574c5f147790b69d8f1292549265f05567685e6c`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `cov` vs `s1`: +0.709 → -0.077 µs.
- `fs0` vs `fs2`: +0.072 → -0.094 µs.
- `fs0` vs `flydsl`: +0.121 → -0.115 µs.
- `fs1` vs `fs2`: +0.197 → -0.059 µs (within copy spread).
- `fs1` vs `flydsl`: +0.247 → -0.128 µs.
- `fs3` vs `f1x0`: +0.163 → -0.645 µs.

## M=25600 N=2048 K=6144: bigstore-xi-fwd (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 373.961 | — |  |
| Coverage final (`cov`) | hand-written assembly | prod | -50.502 | 319.596 | -54.271 (-54.365 to -47.411) |  |
| output-store-hint (sc1) (`s1`) | hand-written assembly | cov | -8.895 | 312.117 | -6.736 (-7.479 to -6.020) |  |
| FlyDSL fs0 | FlyDSL | s1 − FlyDSL | -44.372 | 356.012 | -43.129 (-43.895 to -42.813) |  |
| FlyDSL fs1 | FlyDSL | s1 − FlyDSL | -43.868 | 356.166 | -43.149 (-44.424 to -42.586) |  |
| FlyDSL fs2 | FlyDSL | s1 − FlyDSL | -43.822 | 355.818 | -43.701 (-43.778 to -43.152) |  |
| FlyDSL fs3 | FlyDSL | s1 − FlyDSL | -32.376 | 345.837 | -33.720 (-34.693 to -31.855) |  |
| FlyDSL fs4 | FlyDSL | s1 − FlyDSL | -33.550 | 346.988 | -34.709 (-36.163 to -33.407) |  |
| FlyDSL f1x0 | FlyDSL | s1 − FlyDSL | -44.221 | 356.163 | -43.100 (-44.979 to -42.655) |  |
| FlyDSL flydsl | FlyDSL | s1 − FlyDSL | -44.988 | 356.282 | -43.061 (-45.098 to -42.831) |  |
| FlyDSL best per invocation | FlyDSL | s1 − FlyDSL | -32.376 | 345.837 | -33.720 (-34.693 to -31.855) |  |

4 slots; maximum identical-copy difference 0.599 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `574c5f147790b69d8f1292549265f05567685e6c`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs1`: +0.504 → -0.020 µs (within copy spread).
- `fs0` vs `fs2`: +0.549 → -0.339 µs (within copy spread).
- `fs1` vs `fs2`: +0.045 → -0.566 µs (within copy spread).
- `fs2` vs `f1x0`: -0.399 → +0.497 µs (within copy spread).
- `fs2` vs `flydsl`: -1.165 → +0.320 µs (within copy spread).

## M=5120 N=16384 K=2048: xcdbal-o5-1 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 206.891 | — |  |
| Prior big16k final (`big16k`) | hand-written assembly | prod | -40.624 | 164.680 | -42.044 (-42.527 to -41.908) |  |
| short-store-rounds + pipelined-output-conversion + shared-token-scales + vgpr-half-accumulators (`st`) | hand-written assembly | big16k | -1.694 | 162.661 | -1.896 (-2.019 to -1.846) |  |
| dynamic-tile-queues (`dyn`) | hand-written assembly | st | +15.904 | 179.201 | +16.471 (+16.282 to +16.540) |  |
| FlyDSL fs0 | FlyDSL | st − FlyDSL | -32.553 | 195.234 | -32.594 (-32.683 to -32.573) |  |
| FlyDSL fs1 | FlyDSL | st − FlyDSL | -32.458 | 195.642 | -32.650 (-33.108 to -32.555) |  |
| FlyDSL fs2 | FlyDSL | st − FlyDSL | -32.642 | 195.267 | -32.636 (-32.946 to -32.180) |  |
| FlyDSL fs3 | FlyDSL | st − FlyDSL | -36.875 | 200.672 | -37.914 (-38.011 to -37.733) |  |
| FlyDSL fs4 | FlyDSL | st − FlyDSL | -37.662 | 201.945 | -39.093 (-39.508 to -38.857) |  |
| FlyDSL flydsl | FlyDSL | st − FlyDSL | -32.542 | 195.144 | -32.476 (-33.249 to -32.057) |  |
| FlyDSL best per invocation | FlyDSL | st − FlyDSL | -32.458 | 195.144 | -32.476 (-32.573 to -32.057) |  |

15 slots; maximum identical-copy difference 0.097 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `df1d19b239fd0f3cf6109596581e592bcbbb6959`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `fs0` vs `fs2`: -0.089 → +0.047 µs (within copy spread).
- `fs1` vs `fs2`: -0.184 → +0.162 µs.
- `fs1` vs `flydsl`: -0.084 → +0.174 µs.

## M=1152 N=2048 K=5120: ntstores-n2048-r1 (shared activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| Prior specialized-prologue final (`final`) | hand-patched assembly; hazard fixed | prod | — | 20.743 | -8.092 (-8.151 to -8.085) |  |
| output-store-hint (nt) (`d-alt`) | hand-patched assembly; hazard fixed | final | — | 19.582 | -1.182 (-1.213 to -1.128) |  |
| FlyDSL frozen_best | FlyDSL | d-alt − FlyDSL | — | 23.614 | -4.071 (-4.077 to -4.020) |  |
| FlyDSL flydsl | FlyDSL | d-alt − FlyDSL | — | 23.672 | -4.078 (-4.160 to -4.055) |  |
| FlyDSL best per invocation | FlyDSL | d-alt − FlyDSL | — | 23.614 | -4.055 (-4.071 to -4.020) |  |

72 slots; maximum identical-copy difference 0.036 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `3b60c77c21a39445da668ea41487bbedf3b267fd`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1152 N=2048 K=5120: ntstores-n2048-r1 (full activations; GPU 6)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| Prior specialized-prologue final (`final`) | hand-patched assembly; hazard fixed | prod | — | 22.830 | -10.210 (-10.211 to -10.178) |  |
| output-store-hint (nt) (`d-alt`) | hand-patched assembly; hazard fixed | final | — | 22.137 | -0.680 (-0.752 to -0.678) |  |
| FlyDSL frozen_best | FlyDSL | d-alt − FlyDSL | — | 24.491 | -2.332 (-2.433 to -2.321) |  |
| FlyDSL flydsl | FlyDSL | d-alt − FlyDSL | — | 24.606 | -2.485 (-2.528 to -2.353) |  |
| FlyDSL best per invocation | FlyDSL | d-alt − FlyDSL | — | 24.491 | -2.332 (-2.433 to -2.321) |  |

72 slots; maximum identical-copy difference 0.033 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `3b60c77c21a39445da668ea41487bbedf3b267fd`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1152 N=2048 K=5120: nt2048-r1-2048_5120_1152 (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 33.161 | — |  |
| Previous widerow final (`ours`) | hand-written assembly | prod | -10.756 | 22.617 | -10.544 (-10.552 to -10.523) |  |
| output-store-hint (nt) (`nt`) | hand-written assembly | ours | -1.166 | 21.828 | -0.789 (-0.822 to -0.736) |  |
| output-store-hint (sc1) (`sc1`) | hand-written assembly | ours | -0.489 | 22.157 | -0.455 (-0.462 to -0.445) |  |
| FlyDSL fbest | FlyDSL | nt − FlyDSL | -4.428 | 25.888 | -4.059 (-4.098 to -4.055) |  |
| FlyDSL flydsl | FlyDSL | nt − FlyDSL | -4.450 | 26.059 | -4.157 (-4.320 to -4.079) |  |
| FlyDSL best per invocation | FlyDSL | nt − FlyDSL | -4.428 | 25.888 | -4.059 (-4.098 to -4.055) |  |

25 slots; maximum identical-copy difference 0.017 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `ca601f2f6d0dbc39f07c86d2cf2dcdd57d50e3a7`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=5120 N=512 K=2048: nt2048-r1-512_2048_5120 (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 17.267 | — |  |
| Previous widerow final (`ours`) | hand-written assembly | prod | -6.621 | 10.662 | -6.604 (-6.663 to -6.604) |  |
| output-store-hint (nt) (`nt`) | hand-written assembly | ours | -0.005 | 10.665 | +0.004 (+0.002 to +0.005) | YES (within copy spread) |
| output-store-hint (sc1) (`sc1`) | hand-written assembly | ours | -0.088 | 10.575 | -0.088 (-0.088 to -0.088) |  |
| FlyDSL fbest | FlyDSL | sc1 − FlyDSL | -3.225 | 13.988 | -3.419 (-3.467 to -3.414) |  |
| FlyDSL flydsl | FlyDSL | sc1 − FlyDSL | -3.239 | 14.022 | -3.464 (-3.659 to -3.417) |  |
| FlyDSL best per invocation | FlyDSL | sc1 − FlyDSL | -3.225 | 13.988 | -3.419 (-3.467 to -3.414) |  |

36 slots; maximum identical-copy difference 0.008 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `ca601f2f6d0dbc39f07c86d2cf2dcdd57d50e3a7`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `ours` vs `nt`: +0.005 → -0.004 µs (within copy spread).

## M=8192 N=512 K=1280: nt2048-r1-512_1280_8192 (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 15.681 | — |  |
| Previous widerow final (`ours`) | hand-written assembly | prod | -6.256 | 9.532 | -6.140 (-6.161 to -6.132) |  |
| output-store-hint (nt) (`nt`) | hand-written assembly | ours | -0.011 | 9.529 | +0.001 (-0.003 to +0.004) | YES (range spans zero) (within copy spread) |
| output-store-hint (sc1) (`sc1`) | hand-written assembly | ours | -0.289 | 9.349 | -0.183 (-0.193 to -0.177) |  |
| FlyDSL fbest | FlyDSL | sc1 − FlyDSL | -3.812 | 13.533 | -4.190 (-4.272 to -3.895) |  |
| FlyDSL flydsl | FlyDSL | sc1 − FlyDSL | -3.931 | 13.569 | -4.226 (-4.231 to -4.101) |  |
| FlyDSL best per invocation | FlyDSL | sc1 − FlyDSL | -3.812 | 13.533 | -4.190 (-4.231 to -3.895) |  |

37 slots; maximum identical-copy difference 0.012 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `ca601f2f6d0dbc39f07c86d2cf2dcdd57d50e3a7`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `ours` vs `nt`: +0.011 → -0.001 µs (within copy spread).

## M=1152 N=2048 K=5120: n2048b-original-chain (shared activations; GPU 6)

The A rows follow hipBLASLt's MT96×128 decomposition; the P rows restart from the tuned MT128×96 base and follow the register-weight route. These are separate chains, with references given explicitly below.

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | hand-patched assembly | — | — | 28.811 | — |  |
| tuned-kernels (`base`) | as shipped: generated / launch parameter | prod | -3.220 | 25.625 | -3.185 (-3.220 to -3.183) |  |
| Chain A: xcd-grouping (`A1w8`) | as shipped: generated / launch parameter | prod | -0.444 | 28.358 | -0.450 (-0.473 to -0.442) |  |
| Chain A: scale-load order (`A2r22`) | hand-patched assembly; hazard fixed | A1w8 | — | 28.196 | -0.146 (-0.210 to -0.142) |  |
| Chain A: lds-ring (`A3r33`) | hand-patched assembly; hazard fixed | A2r22 | — | 27.001 | -1.195 (-1.253 to -1.170) |  |
| Chain A: lean-epilogue (`A4r33l`) | hand-patched assembly; hazard fixed | A3r33 | — | 26.899 | -0.098 (-0.102 to -0.073) |  |
| Chain B: preshuffle-to-registers (`Pdtv`) | hand-patched assembly; hazard fixed | base | — | 25.032 | -0.594 (-0.612 to -0.583) |  |
| Chain B: load-spread (`Psp`) | hand-patched assembly; hazard fixed | Pdtv | — | 24.879 | -0.151 (-0.161 to -0.135) |  |
| Chain B: lean-epilogue (`Pspl`) | hand-patched assembly; hazard fixed | Psp | — | 24.918 | +0.039 (+0.032 to +0.039) |  |
| Chain B: wide-output-store (`Px4`) | hand-patched assembly; hazard fixed | Pspl | — | 24.279 | -0.630 (-0.658 to -0.604) |  |
| FlyDSL frozen_best | FlyDSL | Px4 − FlyDSL | — | 23.710 | +0.583 (+0.570 to +0.585) |  |
| FlyDSL flydsl | FlyDSL | Px4 − FlyDSL | — | 23.705 | +0.605 (+0.559 to +0.609) |  |
| FlyDSL best per invocation | FlyDSL | Px4 − FlyDSL | — | 23.681 | +0.605 (+0.583 to +0.609) |  |

72 slots; maximum identical-copy difference 0.021 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `c5f326b18459055c8c005ab3ca3ec928380df650`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## M=1152 N=2048 K=5120: n2048b-original-chain (full activations; GPU 6)

The A rows follow hipBLASLt's MT96×128 decomposition; the P rows restart from the tuned MT128×96 base and follow the register-weight route. These are separate chains, with references given explicitly below.

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | hand-patched assembly | — | — | 33.024 | — |  |
| tuned-kernels (`base`) | as shipped: generated / launch parameter | prod | -3.220 | 28.556 | -4.474 (-4.489 to -4.462) |  |
| Chain A: xcd-grouping (`A1w8`) | as shipped: generated / launch parameter | prod | -0.444 | 33.293 | +0.269 (+0.263 to +0.274) | YES |
| Chain A: scale-load order (`A2r22`) | hand-patched assembly; hazard fixed | A1w8 | — | 32.860 | -0.431 (-0.433 to -0.425) |  |
| Chain A: lds-ring (`A3r33`) | hand-patched assembly; hazard fixed | A2r22 | — | 29.453 | -3.419 (-3.420 to -3.354) |  |
| Chain A: lean-epilogue (`A4r33l`) | hand-patched assembly; hazard fixed | A3r33 | — | 29.367 | -0.097 (-0.100 to -0.086) |  |
| Chain B: preshuffle-to-registers (`Pdtv`) | hand-patched assembly; hazard fixed | base | — | 27.530 | -1.024 (-1.027 to -1.015) |  |
| Chain B: load-spread (`Psp`) | hand-patched assembly; hazard fixed | Pdtv | — | 27.924 | +0.382 (+0.372 to +0.402) |  |
| Chain B: lean-epilogue (`Pspl`) | hand-patched assembly; hazard fixed | Psp | — | 27.950 | +0.024 (+0.022 to +0.026) |  |
| Chain B: wide-output-store (`Px4`) | hand-patched assembly; hazard fixed | Pspl | — | 27.285 | -0.664 (-0.671 to -0.664) |  |
| FlyDSL frozen_best | FlyDSL | Px4 − FlyDSL | — | 24.525 | +2.725 (+2.711 to +2.772) |  |
| FlyDSL flydsl | FlyDSL | Px4 − FlyDSL | — | 24.516 | +2.719 (+2.623 to +2.800) |  |
| FlyDSL best per invocation | FlyDSL | Px4 − FlyDSL | — | 24.516 | +2.725 (+2.719 to +2.800) |  |

72 slots; maximum identical-copy difference 0.014 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `c5f326b18459055c8c005ab3ca3ec928380df650`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

Ranking changes:

- `prod` vs `A1w8`: +0.444 → -0.269 µs.

## M=1792 N=2048 K=5120: midgap-wide-row-loo (full activations; GPU 4)

| Row / optimization | Kind | Δ reference | Old Δ, short µs | New µs | New Δ, sustained µs (range) | Sign change |
|---|---|---|---:|---:|---:|---|
| hipbmm default (`prod`) | library (as shipped) | — | — | 38.237 | — |  |
| weight-refill-spread (`r2g`) | hand-written assembly | prod | -11.227 | 27.356 | -10.886 (-10.893 to -10.846) |  |
| Without wide-row-activation-copies (5 stages) (`m1`) | hand-written assembly | r2g | +0.301 | 27.915 | +0.559 (+0.514 to +0.562) |  |
| FlyDSL fb1 | FlyDSL | r2g − FlyDSL | -6.302 | 33.743 | -6.373 (-6.423 to -6.341) |  |
| FlyDSL fb2 | FlyDSL | r2g − FlyDSL | -6.443 | 33.987 | -6.631 (-6.721 to -6.619) |  |
| FlyDSL flydsl | FlyDSL | r2g − FlyDSL | -5.999 | 33.377 | -6.025 (-6.078 to -6.009) |  |
| FlyDSL best per invocation | FlyDSL | r2g − FlyDSL | -5.999 | 33.377 | -6.025 (-6.078 to -6.009) |  |

21 slots; maximum identical-copy difference 0.055 µs. Per-variant power/clock and forward/reverse medians are in the raw result JSON. Historical revision `5d1363b848e9fb8a4336e8cdb389c57f170d5364`; exact hashes and specifications are in [manifest.json](specs/manifest.json).

## Completion and limitations

[fly-best-audit.json](specs/fly-best-audit.json) verifies inclusion of the latest frozen FlyDSL best configuration for every batch. Eight batches added an additional candidate; acceptance requires that this candidate was timed. Old short-window BEST values use the candidates available in the historical invocation, so candidate-set changes are part of those descriptive comparisons.

54 batch/binding tables complete; 0 pending.

## Mandatory hazard fixes

The coordinator's revised rule permits reported timings only from owned kernels with zero gfx950 hazard sites. The ledger matches every selected original assembly SHA-256, including aliases stored under different paths. Sixteen owned row instances (15 distinct source files) required all-rule `hazscan.py fix`; fixed sources are rescanned to zero and validated against their unfixed rows before timing. The remaining 189 owned row instances were already zero-site. Production, three generated assembly baseline rows, and the shipped tuned N=2048 capture baseline remain as shipped and are labelled that way. Historical short-window numbers involving an owned row with sites are suppressed, including old paired differences and ranking comparisons; their sign changes cannot be assessed against an eligible historical number.

| Batch | Row | Sites before | Sites after | Fixed source SHA-256 |
|---|---|---:|---:|---|
| n2048b-final1 | x4 | 68 | 0 | `2e7d9d57befb8b5b061ceaf48f034b0934508cd06f73f6b11de6bfc559d2bc18` |
| n2048b-final1 | d | 68 | 0 | `75a91a2bb3f46c508c76caa89dea5b365b1d2ebb10d7c1dd34e79e4a7f0cf679` |
| n2048b-final1 | ds | 68 | 0 | `95a22a502bf1d43197e5b2a77eccd3d238ba78953e013414f3ed7426c8de3559` |
| n2048b-final1 | e2t | 102 | 0 | `877dab542bc3abb3e4087599fbfd4c6fa2ac215913b6911ced1344876d5b459c` |
| n2048b-final1 | e2d | 95 | 0 | `a2c6304d6077a5177993f2a09a7e13778ef9cc475ceda1f3ce85ebfa4763682a` |
| n2048b-final1 | e3 | 131 | 0 | `18961e867e423d8c310fa7b06324b0b87b1355217cbbb5476f64ba891981d3fb` |
| n2048b-final1 | e3ws | 120 | 0 | `7fcee223d58dec16a2b811e5008b38ea7bbe1724b78db39b01e949d8498a097e` |
| ntstores-n2048-r1 | final | 120 | 0 | `315eedfc0e6f11952b9b425d7312313f909a0e7f7d1a6a4d1bf9402dad521f60` |
| ntstores-n2048-r1 | d-alt | 120 | 0 | `d5ea397e5d993958f479f5f283044144eb90bf93407956ecd8118d17db4d1a78` |
| n2048b-original-chain | A2r22 | 56 | 0 | `bc26099954541882affc0e382ce52364a91f14399ee0ab78b772ffcdc621bcc5` |
| n2048b-original-chain | A3r33 | 63 | 0 | `ec48b5577c678e1112d148d2627619a19a5c5f95434e9966904f828f32a6e943` |
| n2048b-original-chain | A4r33l | 63 | 0 | `35530571dff0c5e52dcda6a95de17672847679d233354ace2cbd3c7604ca6d63` |
| n2048b-original-chain | Pdtv | 68 | 0 | `9ad401aff30f390922d63e2fa0d4f4b7e81fa56e0d907b74d31f41b2f64c37f8` |
| n2048b-original-chain | Psp | 68 | 0 | `e4035960296f900743d6da5f357a77f9d5d5379d1626f20e978e43e71d44a204` |
| n2048b-original-chain | Pspl | 68 | 0 | `0db9e628f3fde14d735735157fa56934fdcf17143348744c081842341aa2247f` |
| n2048b-original-chain | Px4 | 68 | 0 | `2e7d9d57befb8b5b061ceaf48f034b0934508cd06f73f6b11de6bfc559d2bc18` |

[ledger-match.json](specs/ledger-match.json) records the ledger hash and all 208 exact source-hash matches, including path aliases. [hazard-fixes.json](specs/hazard-fixes.json) records original/fixed hashes, all-rule fixer counts and the independent zero-site rescans. [hazard-validation.json](results/hazard-validation.json) records strict checks, 20-launch determinism, direct bitwise equality across every historical slot, and failed negative controls for each fixed row and both bindings. [control-audit.json](results/control-audit.json) independently checks the raw positive/negative files, exact sources and activity gates. [hazard-acceptance.json](results/hazard-acceptance.json) separates accepted original-to-fixed mappings from pending row/binding entries; acceptance requires all three independently audited fixed timing orders. Unfixed kernels are used only for this required numerical comparison, with no timing values reported. No accepted timing had to be discarded from the four completed large-shape studies: their owned rows were already zero-site.

The early original N=2048 chain lacks its archived `regen-w8x8` capture. Its exact assembly is available; the runner reconstructs the documented grid 192, WGM=8 / WGMXCC=8 (`kernel info1=0x2008`) and `kernel info0=0` through the current production ABI. This is a launch reconstruction, rather than a claim that the missing capture bytes were recovered. Per-variant reconstructed fields and validation results are retained in the raw JSON.

Signs and pairwise rankings use medians of paired differences. A sign change whose new range spans zero remains unresolved. FlyDSL candidate rankings within the measured identical-copy spread are also unresolved; a flip among close candidates does not establish a changed optimization benefit. Old shared-binding values are retained as historical references in the full-binding companion tables and include the binding change.

[gpu-assignment.json](specs/gpu-assignment.json) records the physical GPU for every table; all three orders of a table stay on that GPU. [environment-audit.json](results/environment-audit.json) records the exact library and exported AITER/vLLM/benchmark file-manifest hashes, including working-tree differences. [validation-audit.json](results/validation-audit.json) independently audits exact assembly hashes, historical probe-output hashes, strict checks, 20-run determinism, pointer rotation, paired FlyDSL bytes, production flanks, sustained windows and the activity/drift gates. All three containers use immutable image `sha256:df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784`, FlyDSL 0.4.0, and unpatched hipBLASLt develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c` from TheRock CI run 46930039836. AITER revision `78f416704fa989cc9db3765bcdccc10f89e8afb8` and vLLM revision `ef674770b017ce5e59f358e7472fc785aeb329c1` are contextual labels for the exported source trees; their complete materialized file-manifest hashes in the environment audits identify the exact bytes, including the archived benchmark working-tree edits. [environment-audit-g4.json](results/environment-audit-g4.json) and [environment-audit-g5.json](results/environment-audit-g5.json) retain the separate container checks. The first pilot order predates the explicit FlyDSL determinism field and is covered by the separate `pilot-determinism` control. Historical stress and negative-control evidence belongs to the unchanged kernels; fresh negative controls test the current harness on each selected shape.

