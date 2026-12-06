# Full CI ROCm case-study remeasurement

All matrix dimensions below are hipBLASLt descriptor dimensions, M=output features, N=tokens and K=input features. STEP 0 uses the complete CI run 46930039836 installation with the same-date TheRock torch wheel; exact revisions, wheel URLs and hashes are recorded in [ENVIRONMENT.md](ENVIRONMENT.md).

Every accepted run rotates at least 400 MiB of input and weight storage per variant, with distinct activations, activation scales, weights and weight scales per slot. Every reported kernel passes the strict FP32 check on every slot, 20 bitwise repeats, 300 stress launches, wrong-scale negative control and head/tail guard tests. Hand patches are hazard-scanned with all rules. All variants use paired runs on the same buffers, three variant orders, and sacrificial kernel copies around the default. Capped shapes use 3 s sustained replay and the final 2 s; noisy copy comparisons receive six orders. FlyDSL is the plain AITER call with the shipped vLLM config table.

## 48-shape status table

| M | N | K | hipbmm default µs | FlyDSL (vLLM config) µs | Generated parameter alternative µs | Case-study final µs | Final − FlyDSL µs |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4096 | 1 | 1280 | 3.957 | 2.864 | — | — | — |
| 8192 | 1 | 1280 | 4.518 | 3.606 | — | — | — |
| 5120 | 1 | 2048 | 4.724 | 3.809 | — | — | — |
| 1152 | 1 | 5120 | 5.062 | 4.603 | 4.592 | — | — |
| 1792 | 1 | 5120 | 5.119 | 5.519 | — | — | — |
| 25600 | 1 | 6144 | 31.367 | 25.832 | — | — | — |
| 4096 | 4 | 1280 | 3.977 | 3.032 | — | — | — |
| 8192 | 4 | 1280 | 4.651 | 3.619 | — | — | — |
| 5120 | 4 | 2048 | 4.822 | 3.889 | — | — | — |
| 1152 | 4 | 5120 | 5.332 | 4.859 | — | — | — |
| 1792 | 4 | 5120 | 5.388 | 4.351 | — | — | — |
| 25600 | 4 | 6144 | 31.556 | 26.115 | — | — | — |
| 4096 | 32 | 1280 | 9.074 | 3.622 | 6.943 | 3.247 | -0.372 |
| 8192 | 32 | 1280 | 9.134 | 4.277 | — | 4.003 | -0.273 |
| 5120 | 32 | 2048 | 11.893 | 4.594 | 7.634 | 4.435 | -0.159 |
| 1152 | 32 | 5120 | 16.452 | 5.600 | 11.231 | 4.559 | -1.042 |
| 1792 | 32 | 5120 | 16.605 | 6.095 | — | 5.111 | -1.000 |
| 25600 | 32 | 6144 | 39.247 | 27.850 | 32.789 | 27.087 | -0.763 |
| 4096 | 128 | 1280 | 10.091 | 5.075 | 7.632 | 4.234 | -0.841 |
| 8192 | 128 | 1280 | 10.278 | 6.603 | — | — | — |
| 5120 | 128 | 2048 | 12.814 | 7.272 | — | — | — |
| 1152 | 128 | 5120 | 18.678 | 8.052 | 11.322 | 5.620 | -2.431 |
| 1792 | 128 | 5120 | 19.008 | 8.915 | — | — | — |
| 25600 | 128 | 6144 | 48.122 | 43.579 | 48.069 | — | — |
| 4096 | 512 | 1280 | 12.192 | 8.318 | — | — | — |
| 8192 | 512 | 1280 | 15.488 | 12.876 | — | — | — |
| 5120 | 512 | 2048 | 17.084 | 13.461 | — | — | — |
| 1152 | 512 | 5120 | 25.608 | 12.366 | 17.742 | 10.626 | -1.748 |
| 1792 | 512 | 5120 | 25.934 | 16.032 | — | — | — |
| 25600 | 512 | 6144 | 101.695 | 96.374 | 100.738 | — | — |
| 4096 | 2048 | 1280 | 21.449 | 19.568 | — | — | — |
| 8192 | 2048 | 1280 | 33.231 | 31.171 | — | — | — |
| 5120 | 2048 | 2048 | 31.842 | 33.884 | — | — | — |
| 1152 | 2048 | 5120 | 32.907 | 25.611 | 28.425 | 20.921 | -4.689 |
| 1792 | 2048 | 5120 | 37.708 | 32.802 | — | — | — |
| 25600 | 2048 | 6144 | 377.091 | 362.062 | — | — | — |
| 4096 | 8192 | 1280 | 62.844 | 61.297 | — | — | — |
| 8192 | 8192 | 1280 | 123.324 | 118.575 | 123.274 | — | — |
| 5120 | 8192 | 2048 | 113.620 | 107.346 | — | — | — |
| 1152 | 8192 | 5120 | 64.620 | 67.969 | — | — | — |
| 1792 | 8192 | 5120 | 84.097 | 82.360 | — | — | — |
| 25600 | 8192 | 6144 | 1283.229 | 1248.592 | — | — | — |
| 4096 | 16384 | 1280 | 123.472 | 118.458 | — | — | — |
| 8192 | 16384 | 1280 | 243.018 | 225.793 | — | — | — |
| 5120 | 16384 | 2048 | 209.299 | 198.106 | 209.109 | — | — |
| 1152 | 16384 | 5120 | 126.939 | 125.894 | — | — | — |
| 1792 | 16384 | 5120 | 165.220 | 160.636 | — | — | — |
| 25600 | 16384 | 6144 | 2534.212 | 2448.451 | — | — | — |

## M=1152 N=32 K=5120 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (MT64x64x256, PGR1, StreamK 2-way) | shipped library | 16.468 | — |
| `generated-parameter-search`: MT32x32x512, 1 wave, PGR2, NTA4, StreamK, production policy | TensileLite, existing parameters | 11.214 | -5.253 |
| Chain base, replaces the tuned kernel (`streamk-grid`): MT32x32x256, 1 wave, PGR2, NTA4, grid 144 (4-way split K), uniform summation order off | TensileLite + runtime setting | 10.971 | -0.243 |
| + `last-arrival-splitk`: 4-way split-K reduction | hand-patched assembly | 9.138 | -1.834 |
| + `early-partial-store` + `parallel-reload`: partials stored right after the last MFMA, all peer partials reloaded at once | hand-patched assembly | 8.098 | -1.040 |
| + `xcd-grouping`: a tile's splits on one XCD | hand-patched assembly | 8.008 | -0.087 |
| + `prologue-trim`: guarded straight-line prologue, first loads issued as soon as their addresses are ready | hand-patched assembly | 7.520 | -0.491 |
| + `lds-ring`: 3-stage LDS ring | hand-patched assembly | 6.791 | -0.728 |
| + `lean-epilogue` | hand-patched assembly | 6.213 | -0.576 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) | hand-patched assembly | 6.158 | -0.060 |
| + `preshuffle-to-registers`: preshuffled weights straight to registers, 4 register buffers | hand-patched assembly | 6.018 | -0.146 |
| FlyDSL (vLLM config) | AITER shipped config | 5.593 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 16.468 | — |
| Same kernel, re-timed alongside the rows below | hand-patched assembly | 6.018 | -10.448 |
| + `specialized-prologue` + `direct-epilogue-entry`: launch-guarded fast path at the kernel-argument-preload entry, closed-form tile and split, the 5 K tiles as straight-line code with exact waits, every epilogue address computed in the prologue, partial store right after the last MFMA | hand-patched assembly | 5.509 | -0.511 |
| + `kernarg-preload-loads` (beyond FlyDSL): first two weight K tiles issued from the preloaded kernel arguments, before the kernel-argument wait | hand-patched assembly | 5.116 | -0.386 |
| + `partial-store-scope`: FlyDSL's split-K grid (all splits of a tile on one XCD; 36 tiles padded to 40, grid 160), plain partial stores, device-scope arrival atomic | hand-patched assembly | not re-measured: historical source overwritten: expected e385f5194838f3589578f9a5c8f29ec4049affcab0dc5afa9d1ba045493a058b; found e7584e3b39672cab620a9d8a038d4c39efad22445f3b84e7ea26a7e987eacd5e | — |
| + `staged-packed-sum`: each partial added as it lands, with packed adds | hand-patched assembly | not re-measured: historical source overwritten: expected 7ac64d87218edbacf62660ac8e1bc3fcfc9fb9bc2791736817707273cd1231c8; found 2c04f521de9ef30f9bf5dbb3a202e8e85ee1dc7c6ce57d5efb8c30902de8d1d2 | — |
| + `scale-preload`: each split's weight and activation scale panels loaded once into LDS | hand-patched assembly | not re-measured: historical source overwritten: expected 4347f783ff859420e47d1eedffbe4942b5656b9329c4dd76613ba62913e58079; found d7ea6d5b096a5f1b40f5edd7f9b7460d24e1d195008789c20f742a48d50f9fa6 | — |
| + `five-way-split-k`: K split 5 ways (4 K tiles per split), grid 200, as the five-way split-K decomposition | hand-patched assembly | 4.567 | — |
| FlyDSL (vLLM config) | AITER shipped config | 5.593 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 16.468 | — |
| Same kernel, re-timed alongside the row below | hand-patched assembly | 4.567 | -11.896 |
| + `output-store-hint`: plain BF16 output stores instead of non-temporal (partials stay plain) | hand-patched assembly | 4.562 | 0.005 |
| FlyDSL (vLLM config) | AITER shipped config | 5.593 | — |

Final vs FlyDSL (vLLM config): -1.022 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`s5_s5ds`): 4.567 µs, Δ vs final -0.005 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.

Quoted-number audit:

- Quote 1: `initm32_base` 10.971 µs, paired Δ vs `initm32_tuned` -0.243 µs.
- Quote 2: `exp_remeasure_p_6447de` 7.872 µs, paired Δ vs `initm32_tuned` -3.351 µs.
- Quote 3: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 4: `nt32_d-alt` 4.562 µs, paired step Δ -1.022 µs.
- Quote 5: `s5_s5ds` 4.567 µs, paired step Δ -1.026 µs.
- Quote 6: `nt32_d-alt` 4.562 µs, paired Δ vs `s5_s5ds` 0.005 µs.
- Quote 7: `status-final-32_5120_1152` 4.559 µs, paired step Δ -1.042 µs.
- Quote 8: `initm32_pc` 6.175 µs, paired Δ vs `initm32_p` 0.017 µs.
- Quote 8: `initm512_tuned-p` 17.282 µs, paired Δ vs `initm512_tuned` -0.466 µs.
- Quote 9: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 10: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.

Other quoted instrumentation metrics:

- Metric 1: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.359 µs.

## M=1152 N=128 K=5120 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (MT64x64x256, 4 waves, PGR1) | shipped library | 18.585 | — |
| `generated-parameter-search`: MT32x32x512, 1 wave, PGR2, NTA0, WGM1, StreamK | TensileLite, existing parameters | 11.339 | -7.246 |
| Chain base, replaces the tuned kernel (`streamk-grid`): MT64x64x256, 4 waves, grid 144 (4-way split K), uniform summation order off | TensileLite + runtime setting | 14.890 | 3.553 |
| + `lds-ring`: 4-stage LDS ring | hand-patched assembly | 13.820 | -1.049 |
| + `last-arrival-splitk`: split-K reduction | hand-patched assembly | 12.152 | -1.696 |
| + `parallel-reload`: all 4 partials reloaded at once | hand-patched assembly | 11.603 | -0.549 |
| + `prologue-trim`: fewer run-time divisions, scalar XCD remap, address setup after the first loads | hand-patched assembly | 11.286 | -0.318 |
| + `lean-epilogue` | hand-patched assembly | 10.676 | -0.611 |
| + `arrival-signal`: each wave signals its own arrival, with no barrier (FlyDSL waits at a workgroup barrier and signals once per workgroup) | hand-patched assembly | 10.563 | -0.117 |
| + `early-partial-store`: partials stored at loop end, reload overlaps the post-loop setup | hand-patched assembly | 10.065 | -0.486 |
| + `prefetch-lookahead`: 2 tiles ahead, 3 LDS stages  | hand-patched assembly | 9.575 | -0.491 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) | hand-patched assembly | 9.310 | -0.257 |
| + `specialized-prologue`: compile-time tile/split map, first loads at entry, generic prologue skipped | hand-patched assembly | 8.525 | -0.794 |
| + `xcd-grouping`: a tile's splits on one XCD (grid 160) | hand-patched assembly | 8.050 | -0.490 |
| FlyDSL (vLLM config) | AITER shipped config | 8.101 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 18.585 | — |
| Same kernel, re-timed alongside the rows below | hand-patched assembly | 8.050 | -10.531 |
| + `direct-epilogue-entry`: the fast path completed: K tiles as straight-line code with exact waits, per-tile scales spread over the 4 waves, every epilogue address computed in the prologue, partial store right after the last MFMA (the `specialized-prologue` row above covered only the prologue) | hand-patched assembly | 7.421 | -0.600 |
| + `partial-store-scope`: plain partial stores, device-scope arrival atomic (correct only with a tile's splits on one XCD) | hand-patched assembly | 7.288 | -0.127 |
| + `kernarg-preload-loads` (beyond FlyDSL): weight K tiles 0 and 1 before the kernel-argument wait | hand-patched assembly | 7.168 | -0.094 |
| + `entry-fill`: the whole 3-stage ring issued at entry, activations ahead of the third weight tile; then 4 stages, 3 K tiles ahead, all 4 filled at entry | hand-patched assembly | 6.943 | -0.225 |
| + `scale-preload`: each split's scale panels loaded once into LDS | hand-patched assembly | 6.909 | -0.050 |
| + `staged-packed-sum`: FlyDSL's reduction, each partial added as it lands with packed adds | hand-patched assembly | 6.881 | -0.026 |
| + `copy-issue-order`: LDS reads of tile t issued before the refill copies (FlyDSL's step order) | hand-patched assembly | 6.848 | -0.033 |
| + `own-partial-in-registers` (beyond FlyDSL): the last split keeps its own partial in registers and reloads 3 instead of 4 | hand-patched assembly | 6.786 | -0.072 |
| + `weight-sharing-xcd-map` (beyond FlyDSL, whose map does the opposite): both token tiles of a weight block and all their splits on one XCD, grid 192 | hand-patched assembly | 6.690 | -0.086 |
| + `wide-output-store`: 16-byte BF16 stores, lanes l and l ^ 16 swap halves | hand-patched assembly | 6.536 | -0.147 |
| FlyDSL (vLLM config) | AITER shipped config | 8.101 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 18.585 | — |
| Same kernel, re-timed alongside the rows below | hand-patched assembly | 6.536 | -12.059 |
| + `data-flag-split-exchange` (beyond FlyDSL): no counters or atomics; split j reduces accumulator group j of every wave, the partials carry their own validity (stored as partial + 1, never 0) and readers poll the data | hand-patched assembly | 6.061 | -0.503 |
| + `five-way-split-k`: 5 splits, grid 240 (split 4 only stores its partials) | hand-patched assembly | 5.817 | -0.248 |
| + `output-store-hint`: plain BF16 output stores instead of non-temporal | hand-patched assembly | 5.683 | -0.128 |
| + `epilogue-trim`: output offsets computed before the K loop | hand-patched assembly | 5.678 | -0.001 |
| + `pipelined-polls` (beyond FlyDSL): two poll batches in flight | hand-patched assembly | 5.623 | -0.055 |
| FlyDSL (vLLM config) | AITER shipped config | 8.101 | — |

Final vs FlyDSL (vLLM config): -2.476 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`m128c_ed`): 5.678 µs, Δ vs final 0.055 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.

Non-chain measurement table 2:

- wave start → first load: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- first load → first MFMA: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- first → last MFMA: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- last MFMA → wave end: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- last wave end (from first wave start): not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.

Non-chain measurement table 3:

- final: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- end after the last MFMA (no split-K epilogue): not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- encoded partial stores only, then end: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- same with write-through (`sc1`) partial stores (no dirty lines at kernel end): not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- partial stores + own-group output, no exchange: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- no slot reset: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- no weight loads: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- no activation loads: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.

Quoted-number audit:

- Quote 1: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 2: `m128c_pq` 5.623 µs, paired step Δ -2.476 µs.
- Quote 3: `exp_m128b_o0_4c59b1` 6.587 µs, paired Δ vs `exp_m128b_wd_4c59b1` 0.009 µs.
- Quote 3: `exp_m128b_o1_4c59b1` 6.763 µs, paired Δ vs `exp_m128b_wd_4c59b1` 0.186 µs.
- Quote 3: `exp_m128b_o2_4c59b1` 6.709 µs, paired Δ vs `exp_m128b_wd_4c59b1` 0.183 µs.
- Quote 3: `exp_m128b_o3_4c59b1` 6.712 µs, paired Δ vs `exp_m128b_wd_4c59b1` 0.179 µs.
- Quote 4: `m128c_po` 5.683 µs, paired Δ vs `m128c_x5` -0.128 µs.
- Quote 5: `m128c_pq` 5.623 µs, paired step Δ -2.476 µs.
- Quote 6: `status-final-128_5120_1152` 5.620 µs, paired step Δ -2.431 µs.
- Quote 7: `initm128_plainpartials` 8.098 µs, paired Δ vs `initm128_xcd` 0.045 µs.
- Quote 7: `m128b_pss` 7.288 µs, paired Δ vs `m128b_sp` -0.127 µs.
- Quote 8: `initm128_pc` 9.316 µs, paired Δ vs `initm128_p` 0.003 µs.
- Quote 9: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 10: `exp_m128c_drw_564df5` 6.758 µs, paired Δ vs `exp_m128c_wd_564df5` 0.213 µs.
- Quote 11: `exp_m128b_f5_25e892` 6.942 µs, paired Δ vs `exp_m128b_t1_25e892` 0.090 µs.
- Quote 11: `exp_m128b_f5o_25e892` 6.862 µs, paired Δ vs `exp_m128b_t1_25e892` 0.013 µs.
- Quote 11: `exp_m128c_f5_d6d702` 5.826 µs, paired Δ vs `exp_m128c_fp_d6d702` -0.220 µs.
- Quote 12: not re-measured: The historical epilogue, data-stream or first/last-MFMA attribution requires timestamp instrumentation without a verified immutable source and full-rotation association.
- Quote 13: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 14: `m128c_wd` 6.534 µs, paired Δ vs `exp_m128c_po_f5781f` 0.854 µs.
- Quote 14: `exp_m128c_po_f5781f` 5.682 µs, paired Δ vs `exp_m128c_po_f5781f` 0.000 µs.
- Quote 14: `exp_m128c_a1_f5781f` 5.682 µs, paired Δ vs `exp_m128c_po_f5781f` -0.000 µs.
- Quote 14: `exp_m128c_ed_f5781f` 5.679 µs, paired Δ vs `exp_m128c_po_f5781f` -0.006 µs.
- Quote 14: `exp_m128c_of_f5781f` 5.726 µs, paired Δ vs `exp_m128c_po_f5781f` 0.041 µs.
- Quote 14: `exp_m128c_pp_f5781f` 5.714 µs, paired Δ vs `exp_m128c_po_f5781f` 0.031 µs.
- Quote 14: `exp_m128c_pp3_f5781f` 5.693 µs, paired Δ vs `exp_m128c_po_f5781f` 0.009 µs.
- Quote 15: not re-measured: The historical BF16-partial variant failed the mandated strict FP32 check.
- Quote 16: `exp_m128b_wga_95d7fc` 6.585 µs, paired Δ vs `exp_m128b_pmwd_95d7fc` 0.010 µs.
- Quote 16: `exp_m128b_stg_95d7fc` 6.649 µs, paired Δ vs `exp_m128b_pmwd_95d7fc` 0.072 µs.
- Quote 17: `exp_m128b_wga_95d7fc` 6.585 µs, paired Δ vs `exp_m128b_pmwd_95d7fc` 0.010 µs.
- Quote 17: `exp_m128b_stg_95d7fc` 6.649 µs, paired Δ vs `exp_m128b_pmwd_95d7fc` 0.072 µs.
- Quote 18: `exp_m128b_f5_25e892` 6.942 µs, paired Δ vs `exp_m128b_t1_25e892` 0.090 µs.
- Quote 18: `exp_m128b_f5o_25e892` 6.862 µs, paired Δ vs `exp_m128b_t1_25e892` 0.013 µs.
- Quote 19: `exp_m128b_r1_24cd8a` 8.014 µs, paired Δ vs `exp_m128b_pmwd_8c71e5` 1.333 µs.
- Quote 19: `exp_m128b_r2_24cd8a` 7.989 µs, paired Δ vs `exp_m128b_pmwd_8c71e5` 1.308 µs.
- Quote 20: `exp_m128c_drw_564df5` 6.758 µs, paired Δ vs `exp_m128c_wd_564df5` 0.213 µs.
- Quote 21: not re-measured: The historical BF16-partial variant failed the mandated strict FP32 check.
- Quote 22: `exp_m128b_np_d73021` 6.658 µs, paired Δ vs `exp_m128b_wd_d73021` 0.101 µs.

Other quoted instrumentation metrics:

- Metric 1: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 2: not re-measured: Storage or decomposition arithmetic, rather than a measured latency; the actual matrix dimensions, kernel metadata and launch arguments are recorded in the accepted replay evidence.
- Metric 3: not re-measured: Storage or decomposition arithmetic, rather than a measured latency; the actual matrix dimensions, kernel metadata and launch arguments are recorded in the accepted replay evidence.
- Metric 4: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 5: not re-measured: Load/store-removal attribution uses deliberately incomplete-output diagnostics, which cannot satisfy the required strict FP32 validation. Valid full-kernel timings are reported separately.
- Metric 6: not re-measured: Storage or decomposition arithmetic, rather than a measured latency; the actual matrix dimensions, kernel metadata and launch arguments are recorded in the accepted replay evidence.
- Metric 7: not re-measured: Storage or decomposition arithmetic, rather than a measured latency; the actual matrix dimensions, kernel metadata and launch arguments are recorded in the accepted replay evidence.
- Metric 8: not re-measured: Storage or decomposition arithmetic, rather than a measured latency; the actual matrix dimensions, kernel metadata and launch arguments are recorded in the accepted replay evidence.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.247 µs.

## M=1152 N=512 K=5120 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (Origami: MT64x64x256, 4 waves, PGR1, grid 144, no K split) | shipped library | 25.579 | — |
| `generated-parameter-search`: MT32x64x256, 2 waves, PGR2, NTA0, WGM1, StreamK (reference, not in the chain) | TensileLite, existing parameters | 17.741 | -7.834 |
| Chain base: MT128x64x128, 4 waves, PGR2, grid 216, 3-way split K (the MI355X default), regenerated from develop TensileLite | TensileLite | 20.025 | 2.265 |
| + `lds-ring`: 4-stage LDS ring | hand-patched assembly | 17.624 | -2.377 |
| + `last-arrival-splitk` + `parallel-reload`: last-arrival split-K reduction, all 3 partials reloaded at once | hand-patched assembly | 15.374 | -2.250 |
| + `early-partial-store`: partials stored right after the loop, reload overlaps the epilogue setup | hand-patched assembly | 15.162 | -0.191 |
| + `lean-epilogue` | hand-patched assembly | 14.943 | -0.239 |
| + `prologue-trim`: power-of-two XCD divmod, LDS-read setup after the first loads | hand-patched assembly | 14.829 | -0.092 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) | hand-patched assembly | 14.486 | -0.343 |
| + `arrival-signal`: signal arrival per wave, no barrier or LDS | hand-patched assembly | 14.303 | -0.165 |
| + `wide-output-store`: BF16 output in 16-byte stores via a lane swap | hand-patched assembly | 13.849 | -0.461 |
| + `specialized-prologue`: StreamK setup replaced by a launch-specific fast path | hand-patched assembly | 13.743 | -0.106 |
| FlyDSL (vLLM config) | AITER shipped config | 12.374 | — |

Final vs FlyDSL (vLLM config): 1.370 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`initm512_wide`): 13.849 µs, Δ vs final 0.106 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.
### Chain 2

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipBLASLt default (`hipb_mm`) | shipped library | 25.579 | — |
| Reference: MT64x64x256, 4 waves, PGR2, no K split (nearest tile TensileLite builds today) | TensileLite + generator fix | 19.260 | -6.313 |
| Chain base: MT64x48x256, 4 waves (`MIWaveTile` [1,3]), no K split: FlyDSL's 48 (token) × 64 (weight) tile | TensileLite + prototype generator fixes, scale bytes realigned at run time | 18.101 | -1.159 |
| + `preshuffle-to-registers` | hand-patched assembly | 17.608 | -0.489 |
| + `lean-epilogue` | hand-patched assembly | 16.805 | -0.803 |
| + `xcd-grouping`: FlyDSL's XCD-aware tile mapping (kernel arguments WGM 6, WGMXCC 8) | host parameter | 16.163 | -0.642 |
| + `lds-ring`: 3-stage activation/scale ring | hand-patched assembly | 16.042 | -0.122 |
| + `prologue-trim`: first two weight K tiles issued at kernel entry, ahead of the generic prologue | hand-patched assembly | 15.588 | -0.452 |
| + `wide-output-store`: tile staged in LDS and written as 16-byte chunks of whole 128-byte lines (FlyDSL's epilogue) | hand-patched assembly | 15.421 | -0.165 |
| + `decoupled-weight-waits`: 2 of 4 barriers per K tile removed (write-after-read barriers redundant with the 3-stage ring) | hand-patched assembly | 15.087 | -0.327 |
| + loop trim: dead weight-load bookkeeping and merged ring counters (17 SALU instructions per K tile) | hand-patched assembly | 15.081 | -0.017 |
| + `specialized-prologue`: generic prologue replaced by closed-form setup for this launch | hand-patched assembly | 14.226 | -0.848 |
| + `direct-epilogue-entry`: direct branch to the lean store, no post-loop path selection or store guards | hand-patched assembly | 14.123 | -0.103 |
| + `scale-preload`: whole-K scale panels loaded into LDS once per workgroup, per-K-tile scale loads removed | hand-patched assembly | 13.346 | -0.777 |
| Branch from the row above: + `aligned-scale-reads` on the generated loop (end of the generated-loop chain) | hand-patched assembly | 13.265 | -0.085 |
| FlyDSL (vLLM config) | AITER shipped config | 12.374 | — |

Generated-loop branch final vs FlyDSL (vLLM config): 0.891 µs.

Resume the re-emitted-loop branch from scale preload:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 25.579 | — |
| Scale-preload branch base | hand-patched assembly | 13.346 | -12.235 |
| From the `scale-preload` row: + `lds-read-prefetch`: K loop re-emitted FlyDSL's way: one barrier per K tile, LDS reads of tile t+1 during tile t into a second register set, 3 activation LDS-DMA loads per wave per K tile with no out-of-range rows; same depth (3 stages, weights 2 ahead) | hand-written loop (assembly) | 12.494 | -0.853 |
| + `prefetch-lookahead` (deeper than FlyDSL): 10-stage activation ring, all filled before the loop; weights 3 K tiles ahead in 4 register buffers (FlyDSL (vLLM config): 5 stages, weights 2 ahead) | hand-written loop | 11.940 | -0.556 |
| + `copy-issue-order`: per K tile barrier → activation copies → weight refill → LDS reads → MFMAs (FlyDSL issues the weights first) | hand-written loop | 12.091 | 0.149 |
| + `epilogue-trim`: store addresses computed under the last K tile's MFMAs, no `s_nop 15` pair, first staging barrier dropped | hand-patched assembly | 12.032 | -0.069 |
| + `output-store-hint`: non-temporal output stores | hand-patched assembly | 11.966 | -0.055 |
| + `aligned-scale-reads`: each wave reads its weight-scale dword at an aligned address and odd waves shift it right by 8 bits, instead of an unaligned read at byte offset 1 | hand-patched assembly | 11.794 | -0.179 |
| FlyDSL (vLLM config) | AITER shipped config | 12.374 | — |

Final vs FlyDSL (vLLM config): -0.579 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`b512_c17`): 11.966 µs, Δ vs final 0.179 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.
### Chain 3

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 25.579 | — |
| Chain B final (`aligned-scale-reads` row), re-timed alongside the rows below | hand-written loop | 11.779 | -13.793 |
| + `grouped-activation-prefetch` (new, beyond FlyDSL): activation K tiles fetched 4 at a time every 4 K tiles into the 10-stage ring (distance 7–10) | hand-written loop | 11.208 | -0.571 |
| + row-complete copies (new): each wave fetches both 128-byte K halves of its 8 rows back to back (the generated layout split the halves over different waves) | hand-written loop | 11.181 | -0.036 |
| + `copy-issue-order`: weights first, LDS reads, first MFMA half, then the activation group (FlyDSL's weights-first order) | hand-written loop | 10.834 | -0.331 |
| + `prefetch-lookahead`: 11 activation stages (was 10) | hand-written loop | 10.859 | 0.025 |
| + `xcd-grouping` refined: 4 × 2 per-XCD rectangles (weight tiles 5, 5, 4, 4 × token tiles 6, 5), grid 240, idle workgroups exit at entry | hand-written loop | 10.758 | -0.108 |
| + `wide-row-activation-copies` (new): each activation LDS-DMA copy covers 4 token rows × the whole 256-byte K tile (3 copies per wave), instead of 8 rows × 128 bytes | hand-written loop | 10.670 | -0.091 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from FlyDSL's compact 32×32 tensor (replaces the three expanded scale panels) | hand-written loop | 10.652 | -0.018 |
| FlyDSL (vLLM config) | AITER shipped config | 12.374 | — |

Final vs FlyDSL (vLLM config): -1.720 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`cont512_w5`): 10.670 µs, Δ vs final 0.018 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.

Quoted-number audit:

- Quote 1: `b512_c18` 11.794 µs, paired step Δ -0.579 µs.
- Quote 2: `cont512_w5c` 10.652 µs, paired step Δ -1.720 µs.
- Quote 3: `initm512_base` 20.025 µs, paired Δ vs `prod` -5.569 µs.
- Quote 4: `initm512_pc` 14.486 µs, paired Δ vs `initm512_p` -0.029 µs.
- Quote 4: `initm512_dtv` 15.915 µs, paired Δ vs `initm512_p` 1.446 µs.
- Quote 5: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 6: not re-measured: The historical claim compares shared activations with rotating activations; shared-activation measurements are outside this study.
- Quote 7: `b512_c18` 11.794 µs, paired step Δ -0.579 µs; `b512_c12` 13.265 µs, paired step Δ -0.085 µs; `b512_c18` 11.794 µs, paired step Δ -0.179 µs; `cont512_c18` 11.779 µs, paired step Δ -13.793 µs.
- Quote 8: not re-measured: the historical shared-activation comparison is outside the required full-rotation binding; only the full-rotation chain values above are replacements.
- Quote 9: `b512_c15` 12.091 µs, paired Δ vs `b512_c14` 0.149 µs.
- Quote 10: `exp_remeasure_f44-xcd_b45804` 17.437 µs, paired Δ vs `exp_remeasure_xcd_b45804` 1.290 µs.
- Quote 11: `exp_rotgap_a5_3710a2` 10.769 µs, paired Δ vs `exp_rotgap_a5_3710a2` 0.000 µs.
- Quote 11: `exp_rotgap_a6_2242cb` 10.723 µs, paired Δ vs `exp_rotgap_a5_3710a2` -0.044 µs.
- Quote 11: `exp_rotgap_a7_2242cb` 10.743 µs, paired Δ vs `exp_rotgap_a5_3710a2` -0.021 µs.
- Quote 11: `exp_rotgap_a8_2242cb` 10.884 µs, paired Δ vs `exp_rotgap_a5_3710a2` 0.121 µs.
- Quote 12: not re-measured: the historical shared-activation comparison is outside the required full-rotation binding; only the full-rotation chain values above are replacements.
- Quote 13: `exp_rotgap_zz_3710a2` 11.775 µs, paired Δ vs `exp_rotgap_zz_3710a2` 0.000 µs.
- Quote 14: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 15: `cont512_w5c` 10.652 µs, paired step Δ -1.720 µs.
- Quote 16: `cont512_a5` 10.758 µs, paired Δ vs `cont512_a4` -0.108 µs.
- Quote 16: `cont512_a3` 10.834 µs, paired Δ vs `cont512_a2` -0.331 µs.
- Quote 17: `status-final-512_5120_1152` 10.626 µs, paired step Δ -1.748 µs.
- Quote 18: not re-measured: The historical claim compares shared activations with rotating activations; shared-activation measurements are outside this study.
- Quote 19: not re-measured: no exact source and instrumentation association for this historical timing attribution was verified in the new environment.
- Quote 20: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 21: `exp_rotgap_f2c2_4a05ea` 11.993 µs, paired Δ vs `flydsl` -0.380 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 21: `exp_rotgap_f4c2_4a05ea` 11.760 µs, paired Δ vs `flydsl` -0.615 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 21: `exp_rotgap_f6c2_4a05ea` 11.699 µs, paired Δ vs `flydsl` -0.679 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 21: `exp_rotgap_f3c3_4a05ea` 12.054 µs, paired Δ vs `flydsl` -0.325 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 22: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 23: `b512_c04` 16.042 µs, paired Δ vs `flydsl` 3.667 µs.
- Quote 24: `b512_c09` 14.226 µs, paired Δ vs `b512_c08` -0.848 µs.
- Quote 25: `b512_c11` 13.346 µs, paired Δ vs `b512_c10` -0.777 µs.
- Quote 26: `b512_c06` 15.421 µs, paired Δ vs `b512_c05` -0.165 µs.
- Quote 26: `b512_c10` 14.123 µs, paired Δ vs `b512_c09` -0.103 µs.
- Quote 26: `b512_c16` 12.032 µs, paired Δ vs `b512_c15` -0.069 µs.
- Quote 27: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 28: `exp_r512fix_x_r4_sps` 13.472 µs, paired Δ vs `b512_c11` 0.121 µs.
- Quote 28: `exp_r512fix_x_d2r4l_ewb` 15.396 µs, paired Δ vs `b512_c07` 0.309 µs.
- Quote 29: not re-measured: The historical epilogue, data-stream or first/last-MFMA attribution requires timestamp instrumentation without a verified immutable source and full-rotation association.
- Quote 30: not re-measured: no exact source and instrumentation association for this historical timing attribution was verified in the new environment.
- Quote 31: not re-measured: The historical epilogue, data-stream or first/last-MFMA attribution requires timestamp instrumentation without a verified immutable source and full-rotation association.
- Quote 32: not re-measured: no exact source and instrumentation association for this historical timing attribution was verified in the new environment.
- Quote 33: `exp_n512c_s10d3e_69f8a9` 12.043 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` -0.035 µs.
- Quote 33: `exp_n512c_s10d3eb_69f8a9` 12.027 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` -0.051 µs.
- Quote 33: `exp_n512c_s10d3ea_69f8a9` 12.011 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` -0.059 µs.
- Quote 33: `exp_n512c_s10d3ean_69f8a9` 11.947 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` -0.127 µs.
- Quote 34: `exp_n512c_s10d3e_69f8a9` 12.043 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` -0.035 µs.
- Quote 34: `exp_n512c_s10d3eb_69f8a9` 12.027 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` -0.051 µs.
- Quote 34: `exp_n512c_s10d3ea_69f8a9` 12.011 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` -0.059 µs.
- Quote 34: `exp_n512c_s10d3ean_69f8a9` 11.947 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` -0.127 µs.
- Quote 35: `exp_n512c_s6wlb_a194ba` 11.814 µs, paired Δ vs `exp_n512c_s5d2_a194ba` -0.046 µs.
- Quote 35: `exp_n512c_s8wlb_a194ba` 11.759 µs, paired Δ vs `exp_n512c_s5d2_a194ba` -0.115 µs.
- Quote 36: `exp_n512c_s10d4_33a5b5` 12.277 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` 0.191 µs.
- Quote 36: `exp_n512c_s10d5_33a5b5` 12.438 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` 0.362 µs.
- Quote 36: `exp_n512c_s10d6_33a5b5` 12.572 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` 0.501 µs.
- Quote 36: `exp_n512c_s8d4_33a5b5` 12.320 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` 0.232 µs.
- Quote 36: `exp_n512c_s11d4_33a5b5` 12.185 µs, paired Δ vs `exp_n512c_s10d3_16f4ee` 0.114 µs.
- Quote 37: `exp_n512c_s10f2c2_16f4ee` 12.187 µs, paired Δ vs `exp_n512c_s10bwl_69c864` 0.309 µs.
- Quote 37: `exp_n512c_s10f3c2_16f4ee` 12.110 µs, paired Δ vs `exp_n512c_s10bwl_69c864` 0.227 µs.
- Quote 37: `exp_n512c_s10f4c2_16f4ee` 11.930 µs, paired Δ vs `exp_n512c_s10bwl_69c864` 0.049 µs.
- Quote 37: `exp_n512c_s10f6c2_16f4ee` 11.789 µs, paired Δ vs `exp_n512c_s10bwl_69c864` -0.096 µs.
- Quote 37: `exp_n512c_s10f3c3_16f4ee` 12.262 µs, paired Δ vs `exp_n512c_s10bwl_69c864` 0.372 µs.
- Quote 37: `exp_n512c_s10f4c3_16f4ee` 12.142 µs, paired Δ vs `exp_n512c_s10bwl_69c864` 0.253 µs.
- Quote 38: `exp_n512c_s11bwl_16f4ee` 11.780 µs, paired Δ vs `exp_n512c_s10bwl_69c864` -0.097 µs.

Other quoted instrumentation metrics:

- Metric 1: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.373 µs.

## M=1152 N=2048 K=5120 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (MT96x128x128, 4 waves (`MIWaveGroup` [1,4]), PGR2, StreamK grid 192, no K split) | shipped library | 32.897 | — |
| `generated-parameter-search`: FlyDSL's orientation, MT128x96x256, 4 waves (`MIWaveTile` [2,6], `MIWaveGroup` [4,1]), PGR2, grid 198 | TensileLite, existing parameters | 28.410 | -4.487 |
| + `preshuffle-to-registers`: weights one K tile ahead in 2 register buffers (FlyDSL `bd2`: 2 tiles ahead in 3) | hand-patched assembly | 27.356 | -1.054 |
| + `load-spread`: one global load after each MFMA instead of back to back | hand-patched assembly | 27.756 | 0.391 |
| + `lean-epilogue` | hand-patched assembly | 27.767 | 0.028 |
| + `wide-output-store`: lane swap (`v_permlane16_swap`) pairs the wave's two 16-row subtiles, 6 × 16-byte stores per lane instead of 12 × 8-byte | hand-patched assembly | 27.140 | -0.627 |
| FlyDSL (vLLM config) | AITER shipped config | 25.927 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 32.897 | — |
| Same kernel, re-timed alongside the rows below | hand-patched assembly | 27.122 | -5.775 |
| + `direct-epilogue-entry`: lean store entered straight from the last K iteration (no tail-loop, GSU or post-loop path selection, no epilogue kernel-argument loads or guards, alpha = 1 assumed), last token tile clipped by the output buffer bounds | hand-patched assembly | 26.788 | -0.334 |
| + `whole-line-output-store` (replaces the lane swap): tile staged in LDS, every store instruction writes 4 whole 256-byte token rows (FlyDSL's `store_tile`) | hand-patched assembly | 26.494 | -0.294 |
| + `prefetch-lookahead`: K loop re-emitted with one barrier per K tile, weights 2 K tiles ahead in 3 register buffers (FlyDSL `bd2`), activations in a 2-stage LDS ring read one tile ahead, per-tile scales as generated | hand-written loop (assembly) | 24.957 | -1.538 |
| + `scale-preload`: whole-K scale panels in LDS, per-tile scale loads removed | hand-written loop | 24.659 | -0.271 |
| + `lds-ring`: 3 activation stages, loads 3 tiles ahead of the MFMAs (FlyDSL `nb3`) | hand-written loop | 24.563 | -0.093 |
| + `specialized-prologue`: generic prologue  replaced by closed-form setup , first two weight K tiles issued first | hand-patched assembly | 23.349 | -1.209 |
| FlyDSL (vLLM config) | AITER shipped config | 25.927 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 32.897 | — |
| Same kernel, re-timed alongside the rows below | hand-patched assembly | 23.353 | -9.523 |
| + `lds-ring`: 4 activation stages (was 3); scale panels and output staging moved up, LDS 160 KB | hand-written loop | 23.354 | -0.030 |
| + `load-spread` completed: the 14–20 loads of each K tile spread evenly over its 24 MFMAs (was one load per MFMA from the first MFMA) | hand-written loop | 23.165 | -0.189 |
| FlyDSL (vLLM config) | AITER shipped config | 25.927 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 32.897 | — |
| Same kernel, re-timed alongside the rows below | hand-patched assembly | 23.149 | -9.727 |
| + `wide-row-activation-copies`: 6 copies per wave of 4 token rows × the whole 256-byte K tile, instead of 8 rows × the generated layout's 128-byte K halves | hand-written loop | 22.899 | -0.251 |
| + `copy-issue-order`: weight loads before the activation copies within the spread (FlyDSL's weights-first order) | hand-written loop | 22.660 | -0.246 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from the compact 32×32 tensor | hand-written loop | 22.327 | -0.329 |
| + `output-store-hint`: non-temporal output stores  | hand-written loop | 21.243 | -1.048 |
| FlyDSL (vLLM config) | AITER shipped config | 25.927 | — |

Final vs FlyDSL (vLLM config): -4.656 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`widerow-JN-fwd_w1fc`): 22.327 µs, Δ vs final 1.048 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.

Quoted-number audit:

- Quote 1: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 2: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 3: `n2048b-original-chain_Px4` 27.140 µs, paired Δ vs `flydsl` 1.199 µs.
- Quote 3: `n2048b-final1_e3ws` 23.349 µs, paired Δ vs `flydsl` -2.574 µs.
- Quote 3: `rotgap-timex1-chain-n2048_c7` 23.165 µs, paired Δ vs `flydsl` -2.751 µs.
- Quote 3: `widerow-JN-fwd_w1fc` 22.327 µs, paired Δ vs `flydsl` -3.618 µs.
- Quote 3: `nt2048-r1-2048_5120_1152_nt` 21.243 µs, paired Δ vs `flydsl` -4.656 µs.
- Quote 4: not re-measured: the historical shared-activation comparison is outside the required full-rotation binding; only the full-rotation chain values above are replacements.
- Quote 5: `exp_widerow_lo1_e3359a` 22.722 µs, paired Δ vs `exp_widerow_w1fc_e3359a` 0.398 µs.
- Quote 5: `exp_widerow_lo2_e3359a` 22.590 µs, paired Δ vs `exp_widerow_w1fc_e3359a` 0.274 µs.
- Quote 6: `exp_nt2048_nt_cdb62d` 21.270 µs, paired Δ vs `exp_nt2048_ours_cdb62d` -1.049 µs.
- Quote 6: `exp_nt2048_sc1_cdb62d` 21.857 µs, paired Δ vs `exp_nt2048_ours_cdb62d` -0.458 µs.
- Quote 7: `status-final-2048_5120_1152` 20.921 µs, paired step Δ -4.689 µs.
- Quote 8: `exp_n2048_A4r33l_ac8e4d` 28.840 µs, paired Δ vs `prod` -4.057 µs.
- Quote 9: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 10: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 11: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 12: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 13: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 14: `n2048b-original-chain_base` 28.410 µs, paired Δ vs `prod` -4.487 µs.
- Quote 15: `exp_n2048b_e3v_160b10` 24.688 µs, paired Δ vs `exp_n2048b_Pds_160b10` -2.050 µs.
- Quote 15: `exp_n2048b_e3_160b10` 24.656 µs, paired Δ vs `exp_n2048b_Pds_160b10` -2.021 µs.
- Quote 15: `exp_n2048b_Pds_160b10` 26.718 µs, paired Δ vs `exp_n2048b_Pds_160b10` 0.000 µs.
- Quote 15: `exp_n2048b_e2d_c0e5f2` 24.775 µs, paired Δ vs `exp_n2048b_Pds_160b10` -1.955 µs.
- Quote 15: `exp_n2048b_e1_71454f` 29.676 µs, paired Δ vs `exp_n2048b_Pds_160b10` 2.946 µs.
- Quote 15: `exp_n2048b_e1p_71454f` 28.605 µs, paired Δ vs `exp_n2048b_Pds_160b10` 1.904 µs.
- Quote 16: `exp_n2048b_e3v_160b10` 24.688 µs, paired Δ vs `exp_n2048b_Pds_160b10` -2.050 µs.
- Quote 16: `exp_n2048b_e3_160b10` 24.656 µs, paired Δ vs `exp_n2048b_Pds_160b10` -2.021 µs.
- Quote 16: `exp_n2048b_Pds_160b10` 26.718 µs, paired Δ vs `exp_n2048b_Pds_160b10` 0.000 µs.
- Quote 16: `exp_n2048b_e2d_c0e5f2` 24.775 µs, paired Δ vs `exp_n2048b_Pds_160b10` -1.955 µs.
- Quote 16: `exp_n2048b_e1_71454f` 29.676 µs, paired Δ vs `exp_n2048b_Pds_160b10` 2.946 µs.
- Quote 16: `exp_n2048b_e1p_71454f` 28.605 µs, paired Δ vs `exp_n2048b_Pds_160b10` 1.904 µs.
- Quote 17: `exp_n2048b_e3v_160b10` 24.688 µs, paired Δ vs `exp_n2048b_Pds_160b10` -2.050 µs.
- Quote 17: `exp_n2048b_e3_160b10` 24.656 µs, paired Δ vs `exp_n2048b_Pds_160b10` -2.021 µs.
- Quote 17: `exp_n2048b_Pds_160b10` 26.718 µs, paired Δ vs `exp_n2048b_Pds_160b10` 0.000 µs.
- Quote 17: `exp_n2048b_e2d_c0e5f2` 24.775 µs, paired Δ vs `exp_n2048b_Pds_160b10` -1.955 µs.
- Quote 17: `exp_n2048b_e1_71454f` 29.676 µs, paired Δ vs `exp_n2048b_Pds_160b10` 2.946 µs.
- Quote 17: `exp_n2048b_e1p_71454f` 28.605 µs, paired Δ vs `exp_n2048b_Pds_160b10` 1.904 µs.
- Quote 18: `exp_n2048b_f3_003de7`: not re-measured: historical source overwritten: expected 995835236fe6349266e14804fa45725b807c4c69a98a70153178361bd67d843c; found c1bc8b2e1d8b81a9bef4a12005dcb9a1290a0d0650391668a78890e5e3e0a74d.
- Quote 18: `exp_n2048b_f2_36136b` 24.221 µs, paired Δ vs `flydsl` -1.675 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 18: `exp_n2048b_f3l0_36136b` 23.404 µs, paired Δ vs `flydsl` -2.526 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 18: `exp_n2048b_f3l4_36136b` 23.444 µs, paired Δ vs `flydsl` -2.483 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 18: `exp_n2048b_f3ev_36136b` 23.225 µs, paired Δ vs `flydsl` -2.701 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 18: `exp_n2048b_f3ev0_36136b` 23.205 µs, paired Δ vs `flydsl` -2.722 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 18: `exp_n2048b_f3r3_36136b` 23.410 µs, paired Δ vs `flydsl` -2.502 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 18: `exp_n2048b_f2ev_36136b` 23.790 µs, paired Δ vs `flydsl` -2.091 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 19: `exp_n2048b_sk1_e25ec4` 28.867 µs, paired Δ vs `exp_n2048b_e3ws_e25ec4` 5.446 µs.
- Quote 20: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.

Other quoted instrumentation metrics:

- Metric 1: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.
- Metric 2: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.
- Metric 3: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.195 µs.

## M=1792 N=32 K=5120 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (MT64x64x256, PGR1) | shipped library | 16.553 | — |
| `generated-parameter-search`: MT32x32x512, 1 wave, PGR2, NTA4, grid 56 (no K split) | TensileLite, existing parameters | 11.327 | -5.226 |
| Chain base, replaces the tuned kernel (`streamk-grid`): MT32x32x256, 1 wave, PGR2, NTA4, grid 224 (4-way split K), uniform summation order off | TensileLite + runtime setting | 11.075 | -0.242 |
| + `last-arrival-splitk`: 4-way split-K reduction | hand-patched assembly | 9.343 | -1.732 |
| + `early-partial-store` + `parallel-reload` | hand-patched assembly | 8.303 | -1.044 |
| + `xcd-grouping` | hand-patched assembly | 8.168 | -0.128 |
| + `prologue-trim` | hand-patched assembly | 7.693 | -0.482 |
| + `lds-ring`: 3-stage LDS ring | hand-patched assembly | 6.982 | -0.706 |
| + `lean-epilogue` | hand-patched assembly | 6.416 | -0.564 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) | hand-patched assembly | 6.387 | -0.021 |
| + `preshuffle-to-registers`: 4 register buffers (the M=1152 N=32 K=5120 kernel); timed alongside the rows below, not paired with the row above | hand-patched assembly | 6.307 | -0.078 |
| + `specialized-prologue` + `direct-epilogue-entry` | hand-patched assembly | 5.751 | -0.547 |
| + `kernarg-preload-loads` (beyond FlyDSL) | hand-patched assembly | 5.412 | -0.337 |
| + `partial-store-scope`: FlyDSL's split-K grid (grid 224, no padding needed), plain partial stores, device-scope arrival atomic | hand-patched assembly | not re-measured: historical source overwritten: expected e385f5194838f3589578f9a5c8f29ec4049affcab0dc5afa9d1ba045493a058b; found e7584e3b39672cab620a9d8a038d4c39efad22445f3b84e7ea26a7e987eacd5e | — |
| + `staged-packed-sum` | hand-patched assembly | not re-measured: historical source overwritten: expected 7ac64d87218edbacf62660ac8e1bc3fcfc9fb9bc2791736817707273cd1231c8; found 2c04f521de9ef30f9bf5dbb3a202e8e85ee1dc7c6ce57d5efb8c30902de8d1d2 | — |
| + `scale-preload` | hand-patched assembly | not re-measured: historical source overwritten: expected 4347f783ff859420e47d1eedffbe4942b5656b9329c4dd76613ba62913e58079; found d7ea6d5b096a5f1b40f5edd7f9b7460d24e1d195008789c20f742a48d50f9fa6 | — |
| FlyDSL (vLLM config) | AITER shipped config | 6.117 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 16.553 | — |
| Same kernel, re-timed alongside the row below |  | not re-measured: historical source overwritten: expected 4347f783ff859420e47d1eedffbe4942b5656b9329c4dd76613ba62913e58079; found d7ea6d5b096a5f1b40f5edd7f9b7460d24e1d195008789c20f742a48d50f9fa6 | — |
| + `output-store-hint`: non-temporal partial stores (output stores stay non-temporal) | hand-patched assembly | 4.982 | — |
| FlyDSL (vLLM config) | AITER shipped config | 6.117 | — |

Final vs FlyDSL (vLLM config): -1.135 µs.

Leave-one-out at the final:

Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.

Quoted-number audit:

- Quote 1: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 2: `nt1792_p-alt` 4.982 µs, paired step Δ -1.135 µs.
- Quote 3: `inits1792_pc` 6.404 µs, paired Δ vs `inits1792_p` 0.009 µs.
- Quote 4: `exp_m32b_s5_18dabd` 5.618 µs, paired Δ vs `exp_m32b_pr_18dabd` 0.617 µs.
- Quote 5: not re-measured: the historical shared-activation comparison is outside the required full-rotation binding; only the full-rotation chain values above are replacements.
- Quote 6: `status-final-32_5120_1792` 5.111 µs, paired step Δ -1.000 µs.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.222 µs.

## M=4096 N=32 K=1280 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (MT64x64x256, 4 waves, PGR1, NTA4, grid 64, no K split) | shipped library | 9.084 | — |
| `generated-parameter-search`: MT32x32x256, 1 wave, PGR2, NTA4, grid 128 (best of an 8-kernel sweep) | TensileLite, existing parameters | 6.957 | -2.127 |
| Chain base: FlyDSL's 2-wave tile (`w1x2`): `MIWaveTile` [1,2], `MIWaveGroup` [2,1], each wave 16 weight rows × 32 tokens | TensileLite + even-`MIWaveTile` rule lifted | 6.904 | -0.053 |
| + `preshuffle-to-registers` + `lds-ring`: weights straight to registers 3 K tiles ahead (FlyDSL `bd3`), all 5 activation/scale K tiles in a 5-stage LDS ring (FlyDSL `nb6`) | hand-patched assembly | 5.955 | -0.948 |
| + `lean-epilogue`: whole-tile BF16 store from the accumulators, 8-byte stores | hand-patched assembly | 5.382 | -0.573 |
| + `specialized-prologue`: launch-guarded fast path from kernel entry , per-lane setup before the kernel-argument wait , epilogue arguments checked and store addresses computed in the prologue  | hand-patched assembly | 5.555 | 0.172 |
| + `lds-read-prefetch`: activation/scale registers double-buffered, K tile i+1's LDS reads overlap tile i's MFMAs | hand-patched assembly | 5.536 | -0.014 |
| + `prologue-trim`: first weight tiles issued right after the kernel-argument wait, ahead of the launch guards ; only the weight lane offset computed before them, the rest of the per-lane setup under the first loads  | hand-patched assembly | 5.593 | 0.054 |
| FlyDSL (vLLM config) | AITER shipped config | 3.631 | — |

Continuation of this chain:

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 9.084 | — |
| Same kernel, re-timed alongside the rows below | hand-patched assembly | 3.978 | -5.106 |
| Same schedule re-emitted as a fast path at the kernel-argument-preload entry (the base of the new emitter, not an optimization) | hand-patched assembly | 3.943 | -0.035 |
| + `kernarg-preload-loads` (beyond FlyDSL): the first 3 weight K tiles issued from the preloaded weight address, before the kernel-argument wait | hand-patched assembly | 3.734 | -0.208 |
| + `all-cu-tile`: FlyDSL's best MI350X decomposition, 256 one-wave workgroups of 16 weight rows × 32 tokens, no barrier | hand-patched assembly | 3.731 | -0.003 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from the compact 32×32 tensor, one 40-byte LDS panel per workgroup | hand-patched assembly | 3.717 | -0.014 |
| + `scale-preload`: whole-K activation-scale panel in two LDS-DMA loads instead of one per K tile | hand-patched assembly | 3.705 | -0.012 |
| + `output-store-hint`: plain BF16 output stores (the generated kernel stores non-temporal; FlyDSL's stores are plain) | hand-patched assembly | 3.507 | -0.197 |
| + `epilogue-trim`: alpha = 1 joins the launch guards , accumulators in VGPRs, fewer wait states before the conversion | hand-patched assembly | 3.451 | -0.056 |
| + `entry-fill` (beyond FlyDSL): weight K tiles 3 and 4 issued in the prologue, each just before the activation tile of the same index, so each K tile's wait covers only its own data | hand-patched assembly | 3.304 | -0.148 |
| FlyDSL (vLLM config) | AITER shipped config | 3.631 | — |

Final vs FlyDSL (vLLM config): -0.327 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`s4096b_c7`): 3.451 µs, Δ vs final 0.148 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
- `s4096b_a_nt`: 3.513 µs, Δ vs final 0.210 µs.
- `s4096b_a_w2`: 3.646 µs, Δ vs final 0.343 µs.
- `s4096b_a_pa`: 3.502 µs, Δ vs final 0.199 µs.
- `s4096b_a_cs`: 3.326 µs, Δ vs final 0.023 µs.
- `s4096b_a_sp`: 3.316 µs, Δ vs final 0.012 µs.
- `s4096b_a_ep`: 3.358 µs, Δ vs final 0.055 µs.
### Chain 2 — M=4096 N=32 K=1280

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (TensileLite StreamK) | shipped library | 9.084 | — |
| Previous final (48-shape table kernel), every gfx950 wait-state rule padded | hand-patched assembly | 3.304 | -5.782 |
| + `activation-lookahead` (beyond FlyDSL): only activation K tiles 0–2 of 5 in the prologue, tile t+3 issued right after K tile t's wait | hand-patched assembly | 3.332 | 0.028 |
| + `cross-tile-lds-prefetch`: K tile t+1's `vmcnt` wait, barrier and LDS reads before K tile t's MFMAs (FlyDSL does the same per stage) | hand-patched assembly | 3.273 | -0.059 |
| + `entry-fill` re-tuned: weight K tile 2 after the kernel-argument wait, interleaved with activation tiles 0–2 | hand-patched assembly | 3.250 | -0.023 |
| FlyDSL (vLLM config) | AITER shipped config | 3.631 | — |

Final vs FlyDSL (vLLM config): -0.381 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`short4096_vlb3x`): 3.273 µs, Δ vs final 0.023 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
- `short4096_vp2dnl`: 3.251 µs, Δ vs final 0.001 µs.
- `short4096_vp2dnx`: 3.340 µs, Δ vs final 0.090 µs.
### Chain 2 — M=8192 N=32 K=1280

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (TensileLite StreamK) | shipped library | 9.146 | — |
| Previous final (48-shape table kernel), every gfx950 wait-state rule padded | hand-patched assembly | 4.220 | -4.927 |
| + `activation-lookahead` (beyond FlyDSL): only activation K tiles 0–2 of 5 in the prologue, tile t+3 issued right after K tile t's wait | hand-patched assembly | 4.306 | 0.090 |
| + `cross-tile-lds-prefetch`: K tile t+1's `vmcnt` wait, barrier and LDS reads before K tile t's MFMAs (FlyDSL does the same per stage) | hand-patched assembly | 4.133 | -0.172 |
| + `entry-fill` re-tuned: weight K tile 2 after the kernel-argument wait, interleaved with activation tiles 0–2 | hand-patched assembly | 4.020 | -0.113 |
| FlyDSL (vLLM config) | AITER shipped config | 4.281 | — |

Final vs FlyDSL (vLLM config): -0.261 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`short8192_vlb3x`): 4.133 µs, Δ vs final 0.113 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
- `short8192_vp2cnl`: 4.071 µs, Δ vs final 0.052 µs.
- `short8192_vp2cnx`: 4.183 µs, Δ vs final 0.164 µs.

Quoted-number audit:

- Quote 1: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 2: not re-measured: the historical alternate FlyDSL configs or fixture are outside the required shipped vLLM comparator; the paired shipped-config values above replace the comparator claims.
- Quote 3: `s4096b_c8` 3.304 µs, paired step Δ -0.327 µs.
- Quote 4: `s4096b_a_nt` 3.513 µs, paired Δ vs `s4096b_c8` 0.210 µs.
- Quote 4: `s4096b_a_w2` 3.646 µs, paired Δ vs `s4096b_c8` 0.343 µs.
- Quote 4: `s4096b_a_pa` 3.502 µs, paired Δ vs `s4096b_c8` 0.199 µs.
- Quote 4: `s4096b_a_cs` 3.326 µs, paired Δ vs `s4096b_c8` 0.023 µs.
- Quote 4: `s4096b_a_sp` 3.316 µs, paired Δ vs `s4096b_c8` 0.012 µs.
- Quote 4: `s4096b_a_ep` 3.358 µs, paired Δ vs `s4096b_c8` 0.055 µs.
- Quote 5: `s4096_d3lfehrab` 5.593 µs, paired step Δ 0.054 µs.
- Quote 6: `exp_s4096b_u_all_d933f1` 3.487 µs, paired Δ vs `exp_s4096b_u_base_d933f1` -0.001 µs.
- Quote 7: `s4096b_c8` 3.304 µs, paired step Δ -0.327 µs.
- Quote 8: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 9: `status-final-32_1280_4096` 3.247 µs, paired step Δ -0.372 µs.
- Quote 10: `status-final-32_1280_8192` 4.003 µs, paired step Δ -0.273 µs.
- Quote 11: `s4096_d3` 5.955 µs, paired Δ vs `s4096_tuned` -1.004 µs.
- Quote 11: `s4096_d3lfeh` 5.555 µs, paired Δ vs `s4096_d3l` 0.172 µs.
- Quote 11: `s4096_d3l` 5.382 µs, paired Δ vs `s4096_d3` -0.573 µs.
- Quote 12: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 13: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 14: not re-measured: The historical weight-stream-only diagnostic omits the required activation stream and cannot pass the mandated strict FP32 check.
- Quote 15: not re-measured: no exact source and instrumentation association for this historical timing attribution was verified in the new environment.
- Quote 16: `exp_s4096b_o2_648d2a` 3.342 µs, paired Δ vs `s4096b_c7` -0.110 µs.
- Quote 16: `exp_s4096b_o7_648d2a` 3.336 µs, paired Δ vs `s4096b_c7` -0.115 µs.
- Quote 16: `exp_s4096b_o9_648d2a` 3.346 µs, paired Δ vs `s4096b_c7` -0.106 µs.
- Quote 16: `exp_s4096b_o10_648d2a` 3.341 µs, paired Δ vs `s4096b_c7` -0.111 µs.
- Quote 16: `exp_s4096b_o11_648d2a` 3.492 µs, paired Δ vs `s4096b_c7` 0.041 µs.
- Quote 16: `exp_s4096b_o3_648d2a` 3.492 µs, paired Δ vs `s4096b_c7` 0.040 µs.
- Quote 17: `exp_s4096b_s_p2_b05c3b` 3.468 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` -0.041 µs.
- Quote 17: `exp_s4096b_s_p5_b05c3b` 3.513 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` 0.004 µs.
- Quote 17: `exp_s4096b_s_l2_b05c3b` 3.798 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` 0.289 µs.
- Quote 17: `exp_s4096b_s_l4_b05c3b` 3.483 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` -0.027 µs.
- Quote 17: `exp_s4096b_s_awpre_b05c3b` 3.509 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` -0.000 µs.
- Quote 18: `exp_s4096b_s_p2_b05c3b` 3.468 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` -0.041 µs.
- Quote 18: `exp_s4096b_s_p5_b05c3b` 3.513 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` 0.004 µs.
- Quote 18: `exp_s4096b_s_l2_b05c3b` 3.798 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` 0.289 µs.
- Quote 18: `exp_s4096b_s_l4_b05c3b` 3.483 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` -0.027 µs.
- Quote 18: `exp_s4096b_s_awpre_b05c3b` 3.509 µs, paired Δ vs `exp_s4096b_f1p3csP_b05c3b` -0.000 µs.
- Quote 19: `exp_s4096b_u_lds_d933f1` 3.522 µs, paired Δ vs `exp_s4096b_u_base_d933f1` 0.034 µs.

Other quoted instrumentation metrics:

- Metric 1: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.
- Metric 2: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.014 µs.

## M=4096 N=128 K=1280 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (MT64x64x256, 4 waves, PGR1, NTA4, grid 128) | shipped library | 10.094 | — |
| `generated-parameter-search`: MT32x64x256, 2 waves along tokens (`MIWaveTile` [2,2], `MIWaveGroup` [1,2]), PGR2, NTA4, grid 256 (best of a 32-kernel sweep) | TensileLite, existing parameters | 7.462 | -2.632 |
| Chain base: FlyDSL's 2-wave register-weight tile: MT32x64x256, `MIWaveTile` [1,4], `MIWaveGroup` [2,1], each wave 16 weight rows × 64 tokens, NTA4, grid 256 | TensileLite + even-`MIWaveTile` rule lifted | 7.598 | 0.132 |
| + `specialized-prologue` fast path bundling `preshuffle-to-registers` (3 K tiles ahead), `lds-ring` (all 5 activation/scale K tiles in LDS), `lds-read-prefetch`, `prologue-trim` and `lean-epilogue` (four 8-byte stores per lane) | hand-patched assembly | 5.606 | -1.993 |
| + `kernarg-preload-loads` (beyond FlyDSL): weight K tiles 0–2 issued before the kernel-argument wait | hand-patched assembly | 5.301 | -0.304 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from the compact 32×32 tensor FlyDSL reads, one 40-byte LDS panel per wave | hand-patched assembly | 5.311 | 0.009 |
| + `scale-preload`: whole-K token-scale panels (2 × 1280 B) in LDS | hand-patched assembly | 5.323 | 0.011 |
| + `output-store-hint`: plain BF16 output stores (the generated kernel stores non-temporal; FlyDSL's are plain) | hand-patched assembly | 5.223 | -0.102 |
| + `epilogue-trim`: alpha = 1 launch guard, accumulators in VGPRs, fewer wait states | hand-patched assembly | 5.120 | -0.101 |
| + `mfma-lds-interleave`: each MFMA waits only for its own LDS operands, scales read first | hand-patched assembly | 5.080 | -0.040 |
| + `weight-sharing-xcd-map`: both 64-token tiles of a 32-row weight block on one XCD (FlyDSL's tuned `_xcd` map does the same; its best config does not) | hand-patched assembly | 4.390 | -0.690 |
| + `wide-output-store`: lanes l and l ^ 16 swap halves (`v_permlane16_swap_b32`), 2 × 16-byte stores per lane instead of 4 × 8-byte | hand-patched assembly | 4.301 | -0.089 |
| + `lds-read-interleave` (FlyDSL's form of `lds-read-prefetch`): K tile t+1's LDS reads spread over tile t's MFMAs, one group after each | hand-patched assembly | 4.242 | -0.059 |
| FlyDSL (vLLM config) | AITER shipped config | 5.082 | — |

Final vs FlyDSL (vLLM config): -0.839 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`m4096n128_c11_ws`): 4.301 µs, Δ vs final 0.059 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.

Non-chain measurement table 2:

- wave start → first load: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- prologue (until the first data wait): not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- first data (until the first MFMA): not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- first → last MFMA: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- last MFMA → wave end: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- wave lifetime: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.

Quoted-number audit:

- Quote 1: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 2: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 3: not re-measured: the historical alternate FlyDSL configs or fixture are outside the required shipped vLLM comparator; the paired shipped-config values above replace the comparator claims.
- Quote 4: not re-measured: the historical alternate FlyDSL configs or fixture are outside the required shipped vLLM comparator; the paired shipped-config values above replace the comparator claims.
- Quote 5: `m4096n128_c12_fin` 4.242 µs, paired step Δ -0.839 µs.
- Quote 6: not re-measured: the historical alternate FlyDSL configs or fixture are outside the required shipped vLLM comparator; the paired shipped-config values above replace the comparator claims.
- Quote 7: `m4096n128_c12_fin` 4.242 µs, paired step Δ -0.839 µs.
- Quote 8: `status-final-128_1280_4096` 4.234 µs, paired step Δ -0.841 µs.
- Quote 9: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 10: `m4096n128_c11_ws` 4.301 µs, paired Δ vs `m4096n128_c10_xm` -0.089 µs.
- Quote 11: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 12: not re-measured: The historical epilogue, data-stream or first/last-MFMA attribution requires timestamp instrumentation without a verified immutable source and full-rotation association.
- Quote 13: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 14: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 15: not re-measured: The historical epilogue, data-stream or first/last-MFMA attribution requires timestamp instrumentation without a verified immutable source and full-rotation association.
- Quote 16: not re-measured: The historical split-K cost or projected saving relies on a diagnostic without the required final reduction; it cannot pass the mandated strict FP32 check.
- Quote 17: `m4096n128_t_w2x2` 4.718 µs, paired Δ vs `m4096n128_c12_fin` 0.478 µs.
- Quote 17: `m4096n128_t_kw2` 4.910 µs, paired Δ vs `m4096n128_c12_fin` 0.672 µs.
- Quote 18: `exp_m4096n128_fi1_eac41e` 4.223 µs, paired Δ vs `exp_m4096n128_sw_eac41e` -0.076 µs.
- Quote 18: `exp_m4096n128_fi2_eac41e` 4.239 µs, paired Δ vs `exp_m4096n128_sw_eac41e` -0.060 µs.
- Quote 18: `exp_m4096n128_fi4_eac41e` 4.245 µs, paired Δ vs `exp_m4096n128_sw_eac41e` -0.053 µs.
- Quote 18: `exp_m4096n128_fi6_eac41e` 4.239 µs, paired Δ vs `exp_m4096n128_sw_eac41e` -0.060 µs.
- Quote 18: `exp_m4096n128_fi8_eac41e` 4.297 µs, paired Δ vs `exp_m4096n128_sw_eac41e` -0.002 µs.
- Quote 19: `m4096n128_t_lds` 4.345 µs, paired Δ vs `m4096n128_c12_fin` 0.106 µs.
- Quote 20: `exp_m4096n128_w_s0_f2fe74` 4.237 µs, paired Δ vs `m4096n128_c12_fin` -0.002 µs.
- Quote 20: `exp_m4096n128_w_s1_f2fe74` 4.237 µs, paired Δ vs `m4096n128_c12_fin` -0.006 µs.
- Quote 20: `exp_m4096n128_w_ss_f2fe74` 4.236 µs, paired Δ vs `m4096n128_c12_fin` -0.006 µs.
- Quote 20: `exp_m4096n128_w_sc1_f2fe74` 4.702 µs, paired Δ vs `m4096n128_c12_fin` 0.459 µs.
- Quote 20: `exp_m4096n128_w_bs1_f2fe74` 4.234 µs, paired Δ vs `m4096n128_c12_fin` -0.009 µs.

Other quoted instrumentation metrics:

- Metric 1: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.
- Metric 2: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.
- Metric 3: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 4: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 5: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 6: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 7: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 8: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 9: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 10: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 11: not re-measured: Storage or decomposition arithmetic, rather than a measured latency; the actual matrix dimensions, kernel metadata and launch arguments are recorded in the accepted replay evidence.
- Metric 12: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.029 µs.

## M=5120 N=32 K=2048 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (MT64x64x256, 8 waves, grid 64) | shipped library | 11.914 | — |
| `generated-parameter-search`: MT32x32x512, 1 wave (`MIWaveTile` [2,2]), PGR2, NTA4, grid 160 (best of a 7-kernel sweep) | TensileLite, existing parameters | 7.633 | -4.279 |
| Chain base: FlyDSL's 2-wave tile (`w1x2`): MT32x32x256, `MIWaveTile` [1,2], `MIWaveGroup` [2,1], NTA4, grid 160 | TensileLite + even-`MIWaveTile` rule lifted | 8.326 | 0.695 |
| + `specialized-prologue` fast path bundling `preshuffle-to-registers` (3 K tiles ahead), `lds-ring` (all 8 activation/scale K tiles in LDS, as FlyDSL's `nb5` of 512-K stages), `lds-read-prefetch`, `prologue-trim` and `lean-epilogue` | hand-patched assembly | 5.016 | -3.308 |
| + `kernarg-preload-loads` (beyond FlyDSL): 3 weight K tiles issued before the kernel-argument wait | hand-patched assembly | 4.799 | -0.217 |
| + `AIHPBLAS-5999-compact-scales`: weight scales from the compact 32×32 tensor, one 64-byte LDS panel per wave | hand-patched assembly | 4.728 | -0.072 |
| + `scale-preload`: whole-K token-scale panel (2 KB) in two LDS-DMA loads | hand-patched assembly | 4.691 | -0.037 |
| + `output-store-hint`: plain BF16 output stores (FlyDSL's are plain) | hand-patched assembly | 4.638 | -0.056 |
| + `epilogue-trim`: alpha = 1 launch guard, accumulators in VGPRs, fewer wait states | hand-patched assembly | 4.571 | -0.066 |
| + `mfma-lds-interleave`: one partial `lgkmcnt` wait per MFMA, scales read first | hand-patched assembly | 4.565 | -0.005 |
| + `prefetch-lookahead`: 2 weight K tiles before the kernel-argument wait, weights 4 K tiles ahead (was 3 and 3; FlyDSL's `bd2` of 512-K tiles also keeps 4 of our tiles ahead) | hand-patched assembly | 4.534 | -0.033 |
| FlyDSL (vLLM config) | AITER shipped config | 4.598 | — |

Final vs FlyDSL (vLLM config): -0.067 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`s5120_c7_lg`): 4.565 µs, Δ vs final 0.033 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
Other isolated leave-one-out variants: not re-measured; no exact assembly at this final is identified in the historical records.
### Chain 2

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default | shipped library | 11.914 | — |
| Previous final, every gfx950 wait-state rule padded (the 48-shape kernel had 63 hazard-scan sites) | hand-patched assembly | 4.527 | -7.390 |
| + `activation-lookahead` (beyond FlyDSL): activation K tiles 0–5 in the prologue, tiles 6 and 7 issued at the waits of K tiles 0 and 1 | hand-patched assembly | 4.450 | -0.078 |
| + `cross-tile-lds-prefetch`: K tile t+1's `vmcnt` wait, barrier and LDS reads before K tile t's MFMAs | hand-patched assembly | 4.430 | -0.021 |
| FlyDSL (vLLM config) | AITER shipped config | 4.598 | — |

Final vs FlyDSL (vLLM config): -0.165 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`short5120_alook`): 4.450 µs, Δ vs final 0.021 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
- `short5120_looal`: 4.514 µs, Δ vs final 0.085 µs.

Non-chain measurement table 3:

- kernel arguments in: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- K tile 0 data: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- K tile 4 data: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- last MFMA: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- median wave lifetime: not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.
- µs (Δ vs final): not re-measured: historical timestamp or incomplete-output diagnostic; no exact instrumentation source and valid-output association verified for full-CI remeasurement.

Quoted-number audit:

- Quote 1: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 2: not re-measured: the historical alternate FlyDSL configs or fixture are outside the required shipped vLLM comparator; the paired shipped-config values above replace the comparator claims.
- Quote 3: not re-measured: Historical FlyDSL ablation changes its kernel configuration; this study requires the plain AITER call with the shipped vLLM configuration only.
- Quote 4: `s5120_c8_fin` 4.534 µs, paired step Δ -0.067 µs.
- Quote 5: `s5120_c8_fin` 4.534 µs, paired step Δ -0.067 µs.
- Quote 6: not re-measured: The historical split-K cost or projected saving relies on a diagnostic without the required final reduction; it cannot pass the mandated strict FP32 check.
- Quote 7: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 8: `exp_s5120_m01_be603a` 4.485 µs, paired Δ vs `exp_s5120_m00_4e9aa0` -0.020 µs.
- Quote 8: `exp_s5120_m10_4e9aa0` 4.544 µs, paired Δ vs `exp_s5120_m00_4e9aa0` 0.040 µs.
- Quote 8: `exp_s5120_m11_4e9aa0` 4.531 µs, paired Δ vs `exp_s5120_m00_4e9aa0` 0.025 µs.
- Quote 8: `exp_s5120_m20_4e9aa0` 4.507 µs, paired Δ vs `exp_s5120_m00_4e9aa0` 0.006 µs.
- Quote 8: `exp_s5120_m21_4e9aa0` 4.492 µs, paired Δ vs `exp_s5120_m00_4e9aa0` -0.013 µs.
- Quote 9: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 10: `status-final-32_2048_5120` 4.435 µs, paired step Δ -0.159 µs.
- Quote 11: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 12: not re-measured: The historical weight-stream-only diagnostic omits the required activation stream and cannot pass the mandated strict FP32 check.
- Quote 13: not re-measured: The historical split-K cost or projected saving relies on a diagnostic without the required final reduction; it cannot pass the mandated strict FP32 check.
- Quote 14: not re-measured: The historical split-K cost or projected saving relies on a diagnostic without the required final reduction; it cannot pass the mandated strict FP32 check.
- Quote 15: `exp_s5120_hp2_3efa47` 4.733 µs, paired Δ vs `exp_s5120_m01_be603a` 0.248 µs.
- Quote 15: `exp_s5120_hp3_3efa47` 4.787 µs, paired Δ vs `exp_s5120_m01_be603a` 0.301 µs.
- Quote 15: `exp_s5120_hp4_3efa47` 4.950 µs, paired Δ vs `exp_s5120_m01_be603a` 0.465 µs.
- Quote 15: `exp_s5120_hp5_3efa47` 4.875 µs, paired Δ vs `exp_s5120_m01_be603a` 0.391 µs.
- Quote 15: `exp_s5120_hp3l4_3efa47` 4.729 µs, paired Δ vs `exp_s5120_m01_be603a` 0.245 µs.
- Quote 15: `exp_s5120_hp3nt_3efa47` 4.956 µs, paired Δ vs `exp_s5120_m01_be603a` 0.470 µs.
- Quote 15: `exp_s5120_hp0_3efa47` 4.588 µs, paired Δ vs `exp_s5120_m01_be603a` 0.103 µs.

Other quoted instrumentation metrics:

- Metric 1: not re-measured: Load/store-removal attribution uses deliberately incomplete-output diagnostics, which cannot satisfy the required strict FP32 validation. Valid full-kernel timings are reported separately.
- Metric 2: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.
- Metric 3: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 4: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 5: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 6: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 7: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 8: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.053 µs.

## M=25600 N=32 K=6144 Case Study

### Chain 1

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default (Origami: MT128x32x256, 4 waves (`MIWaveTile` [2,2], `MIWaveGroup` [4,1]), PGR1, NTA4, grid 200, no K split) | shipped library | 39.258 | — |
| `generated-parameter-search`: same tile, PGR2 (best of a 14-kernel sweep) | TensileLite, existing parameters | 32.847 | -6.405 |
| + `lds-ring`: 3-stage LDS ring, 2 tiles ahead | hand-patched assembly | 32.360 | -0.488 |
| + `AIHPBLAS-5998-preshuffle`: preshuffled weights (COL16_4R16) through the ring | hand-patched assembly | 31.990 | -0.370 |
| + `preshuffle-to-registers`: weights straight to registers 3 K tiles ahead (FlyDSL `bd3`), activations and scales in a 4-stage 16 KB LDS ring | hand-patched assembly | 30.996 | -0.994 |
| + `lean-epilogue`: BF16 stored from the accumulators right after the last MFMA | hand-patched assembly | 30.581 | -0.415 |
| + `AIHPBLAS-5999-compact-scales`: one 192-byte panel of 32×32 weight scales per wave, loaded into LDS once | hand-patched assembly | 30.002 | -0.579 |
| + `decoupled-weight-waits`: the per-tile barrier waits only for the activation tile, each wave waits for its own weights afterwards; activation scales loaded straight to a register | hand-patched assembly | 29.634 | -0.368 |
| + `prologue-trim`: first weight K tiles issued at kernel entry, ahead of the generic prologue | hand-patched assembly | 29.465 | -0.169 |
| + `scale-preload`: whole-K activation-scale panel (6 KB) loaded once per workgroup | hand-patched assembly | 29.563 | 0.069 |
| + `prefetch-lookahead`: activations 5 K tiles ahead in 6 × 8 KB LDS stages, weights 2 ahead in 3 register buffers (was 3 and 3; FlyDSL `nb8`, `bd3`) | hand-patched assembly | 28.579 | -0.963 |
| + `copy-issue-order`: FlyDSL's per-tile order, weights right after the barrier, activation copies after the LDS reads | hand-patched assembly | 28.588 | -0.001 |
| + `whole-line-output-store`: tile staged in LDS, 16-byte chunks of whole 128-byte lines | hand-patched assembly | 28.013 | -0.555 |
| + `specialized-prologue` + `direct-epilogue-entry`: closed-form setup after the early weights, straight to the lean store with no argument guards | hand-patched assembly | 27.486 | -0.515 |
| + `load-spread`: each weight refill's second K half issued after the first K half's MFMAs | hand-patched assembly | 27.284 | -0.222 |
| FlyDSL (vLLM config) | AITER shipped config | 28.044 | — |

Final vs FlyDSL (vLLM config): -0.818 µs.

Leave-one-out at the final:

- Remove the final retained optimization (`n25600_spro`): 27.486 µs, Δ vs final 0.222 µs. This is the final row’s direct predecessor, retaining all earlier optimizations.
- `n25600_look`: 28.579 µs, Δ vs final 1.295 µs.

Quoted-number audit:

- Quote 1: not re-measured: measurement-method statement; current run counts, order gates and timer windows are documented above, with no historical performance value to replace.
- Quote 2: `n25600_spread` 27.284 µs, paired step Δ -0.818 µs.
- Quote 3: `status-final-32_6144_25600` 27.087 µs, paired step Δ -0.763 µs.
- Quote 4: not re-measured: no exact source and instrumentation association for this historical timing attribution was verified in the new environment.
- Quote 5: `n25600_dtv3` 30.996 µs, paired step Δ -0.994 µs; `n25600_spro` 27.486 µs, paired step Δ -0.515 µs.
- Quote 6: not re-measured: no exact source and instrumentation association for this historical timing attribution was verified in the new environment.
- Quote 7: `exp_s25600b_tl_3bfd01` 27.591 µs, paired Δ vs `flydsl` -0.449 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 7: `exp_s25600b_tp_3bfd01` 27.647 µs, paired Δ vs `flydsl` -0.393 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 8: not re-measured: The historical diagnostic omits required computation, input loads or split-K fixup and cannot pass the mandated strict FP32 check.
- Quote 9: `exp_s25600b_x8_bdf710` 27.518 µs, paired Δ vs `exp_s25600b_spro_bdf710` 0.062 µs.
- Quote 9: `exp_s25600b_spread_bdf710`: not re-measured: historical source overwritten: expected 89c77818742c5ee3066bd4e5b55bdfd7c9556f69d35c8a22418b4e5f16072e11; found c066b54e9b3afe6c932526b4ec7e13698dc5e2b801c92a230698539cb861a9a8.
- Quote 9: `exp_s25600b_ws1_35d78c` 27.310 µs, paired Δ vs `exp_s25600b_spro_bdf710` -0.177 µs.
- Quote 10: `exp_s25600b_ford_d8a463` 29.463 µs, paired Δ vs `exp_s25600b_f7sfe_45458e` -0.015 µs.
- Quote 10: `exp_s25600b_fine_d8a463` 29.493 µs, paired Δ vs `exp_s25600b_f7sfe_45458e` 0.012 µs.
- Quote 11: `exp_s25600b_ford_d8a463` 29.463 µs, paired Δ vs `exp_s25600b_f7sfe_45458e` -0.015 µs.
- Quote 11: `exp_s25600b_fine_d8a463` 29.493 µs, paired Δ vs `exp_s25600b_f7sfe_45458e` 0.012 µs.
- Quote 12: `exp_s25600b_s23o_5d1873` 27.658 µs, paired Δ vs `exp_s25600b_s27o_5d1873` -0.020 µs.
- Quote 12: `exp_s25600b_s24o_5d1873` 27.627 µs, paired Δ vs `exp_s25600b_s27o_5d1873` -0.078 µs.
- Quote 12: `exp_s25600b_s25o_5d1873` 27.632 µs, paired Δ vs `exp_s25600b_s27o_5d1873` -0.063 µs.
- Quote 12: `exp_s25600b_s26o_5d1873` 27.730 µs, paired Δ vs `exp_s25600b_s27o_5d1873` 0.050 µs.
- Quote 13: `exp_s25600b_s37f_5d1873` 27.723 µs, paired Δ vs `exp_s25600b_s25f_5d1873` 0.180 µs.
- Quote 13: `exp_s25600b_s17f_47ddc6` 28.118 µs, paired Δ vs `exp_s25600b_s25f_5d1873` 0.617 µs.
- Quote 14: `exp_s25600b_w20_95392a` 27.905 µs, paired Δ vs `flydsl` -0.135 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 14: `exp_s25600b_w22_95392a` 27.812 µs, paired Δ vs `flydsl` -0.227 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 14: `exp_s25600b_w24_95392a` 27.454 µs, paired Δ vs `flydsl` -0.586 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 14: `exp_s25600b_w26_95392a` 27.662 µs, paired Δ vs `flydsl` -0.377 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 14: `exp_s25600b_k0_f90744` 27.696 µs, paired Δ vs `flydsl` -0.363 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 14: `exp_s25600b_k2_f90744` 27.608 µs, paired Δ vs `flydsl` -0.438 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 14: `exp_s25600b_k6_f90744` 27.701 µs, paired Δ vs `flydsl` -0.388 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 15: `exp_s25600b_b25_db548a` 27.383 µs, paired Δ vs `exp_s25600b_ws_db548a` 0.076 µs.
- Quote 15: `exp_s25600b_b24_db548a` 27.405 µs, paired Δ vs `exp_s25600b_ws_db548a` 0.091 µs.
- Quote 15: `exp_s25600b_b26_db548a` 27.412 µs, paired Δ vs `exp_s25600b_ws_db548a` 0.098 µs.
- Quote 16: `exp_s25600b_tl_3bfd01` 27.591 µs, paired Δ vs `flydsl` -0.449 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 16: `exp_s25600b_tp_3bfd01` 27.647 µs, paired Δ vs `flydsl` -0.393 µs.
  Historical paired delta not re-measured: Exact historical baseline unavailable; displayed delta is against shipped FlyDSL only.
- Quote 17: `exp_s25600b_s25fn_921f8d` 27.472 µs, paired Δ vs `exp_s25600b_s25f_5d1873` -0.043 µs.
- Quote 17: `exp_s25600b_s25fh_921f8d` 27.476 µs, paired Δ vs `exp_s25600b_s25f_5d1873` -0.036 µs.
- Quote 17: `exp_s25600b_s25fnh_921f8d` 27.513 µs, paired Δ vs `exp_s25600b_s25f_5d1873` 0.013 µs.
- Quote 18: not re-measured: no exact source and instrumentation association for this historical timing attribution was verified in the new environment.

Other quoted instrumentation metrics:

- Metric 1: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.
- Metric 2: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 3: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 4: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 5: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 6: not re-measured: Historical in-kernel timestamp or trace attribution has no immutable instrumentation-source hash and full-rotation launch association preserved for this value; the valid-output kernel medians are reported separately.
- Metric 7: not re-measured: The historical hardware-counter or thread-trace attribution is not a paired full-rotation measurement in the new CI environment; no immutable full-rotation profiling launch association is preserved for this value. It is not inferred from the new whole-kernel timings.

Run-to-run noise: the largest range of paired Δs for these measured comparisons is 0.119 µs.
