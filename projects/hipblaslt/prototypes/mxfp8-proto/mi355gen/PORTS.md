# Task E: port requirements

Dimensions below use hipBLASLt M=weight rows, N=tokens and K=reduction; PyTorch output is Y[N,M]. Lists describe the current retained final, without building replacement kernels.

## M=1152 N=32 K=5120

Destination: `flydsl_bmm_mxfp8_mfma_t32x32x256_w2x2_nb5_sk4_nt_xcd`. Current final: `nt32_d-alt`.

- [`last-arrival-splitk`](#last-arrival-splitk): 4-way split-K reduction (current row `initm32_reduce`).
- [`early-partial-store`](#early-partial-store) + [`parallel-reload`](#parallel-reload): partials stored right after the last MFMA, all peer partials reloaded at once (current row `initm32_early`).
- [`xcd-grouping`](#xcd-grouping): a tile's splits on one XCD (current row `initm32_xcd`).
- [`prologue-trim`](#prologue-trim): guarded straight-line prologue, first loads issued as soon as their addresses are ready (current row `initm32_fast`).
- [`lds-ring`](#lds-ring): 3-stage LDS ring (current row `initm32_ring`).
- [`lean-epilogue`](#lean-epilogue) (current row `initm32_lean`).
- [`AIHPBLAS-5998-preshuffle`](#aihpblas-5998-preshuffle): preshuffled weights (COL16_4R16) (current row `initm32_p`).
- [`preshuffle-to-registers`](#preshuffle-to-registers): preshuffled weights straight to registers, 4 register buffers (current row `initm32_dtv4`).
- [`specialized-prologue`](#specialized-prologue) + [`direct-epilogue-entry`](#direct-epilogue-entry): launch-guarded fast path at the kernel-argument-preload entry, closed-form tile and split, the 5 K tiles as straight-line code with exact waits, every epilogue address computed in the prologue, partial store right after the last MFMA (current row `m32_sp`).
- [`kernarg-preload-loads`](#kernarg-preload-loads) (beyond FlyDSL): first two weight K tiles issued from the preloaded kernel arguments, before the kernel-argument wait (current row `m32_kp`).
- partial-store-scope + staged-packed-sum + scale-preload + five-way-split-k: plain partial stores, device-scope arrival, staged packed sums, whole scale panels, grid 200 (current row `s5_s5ds`).
- [`output-store-hint`](#output-store-hint): plain BF16 output stores instead of non-temporal (partials stay plain) (current row `nt32_d-alt`).

The destination has four waves, versus the current one-wave final, and retains four-way split K rather than the final five-way split K (grid 200). With 32x32 output, each wave owns an 16x16 quadrant and computes fewer accumulators; every output lane map, scale byte selector and partial offset must change. Fixed five-K-tile straight-line scheduling assumes the current split size and cannot be copied into a four-way partition of K=5120 (five DepthU256 steps versus four for the final five-way partition). Last-arrival reduction and XCD grouping are transferable, but wave and split arrival coordination must cover all four waves. Compact scales still have one weight-scale row per 32 weights; two weight-side waves share that row. Non-temporal output is selected in the vLLM name, while the current final uses plain output; preserve this as an explicitly ported choice.

## M=1792 N=32 K=5120

Destination: `flydsl_bmm_mxfp8_mfma_t32x32x256_w2x2_nb4_sk4_nt_xcd`. Current final: `nt1792_p-alt`.

- [`last-arrival-splitk`](#last-arrival-splitk): 4-way split-K reduction (current row `inits1792_reduce`).
- [`early-partial-store`](#early-partial-store) + [`parallel-reload`](#parallel-reload) (current row `inits1792_early`).
- [`xcd-grouping`](#xcd-grouping) (current row `inits1792_xcd`).
- [`prologue-trim`](#prologue-trim) (current row `inits1792_fast`).
- [`lds-ring`](#lds-ring): 3-stage LDS ring (current row `inits1792_ring`).
- [`lean-epilogue`](#lean-epilogue) (current row `inits1792_lean`).
- [`AIHPBLAS-5998-preshuffle`](#aihpblas-5998-preshuffle): preshuffled weights (COL16_4R16) (current row `inits1792_p`).
- [`preshuffle-to-registers`](#preshuffle-to-registers): 4 register buffers (the M=1152 N=32 K=5120 kernel); timed alongside the rows below, not paired with the row above (current row `m1792_dtv4`).
- [`specialized-prologue`](#specialized-prologue) + [`direct-epilogue-entry`](#direct-epilogue-entry) (current row `m1792_sp`).
- [`kernarg-preload-loads`](#kernarg-preload-loads) (beyond FlyDSL) (current row `m1792_kp`).
- partial-store-scope + staged-packed-sum + scale-preload + output-store-hint: device-scope arrival, staged sums, scale panels, non-temporal partial stores (current row `nt1792_final`).
- [`output-store-hint`](#output-store-hint): non-temporal partial stores (output stores stay non-temporal) (current row `nt1792_p-alt`).

Four waves replace the current one-wave tile. The current final keeps four-way split K (grid 224); that split count is compatible, but wave-local accumulator layout, partial addressing, lane masks and arrival synchronization must change for four 16x16 quadrants. Each 32-weight block has a shared scale row across its two weight-side waves. Whole-K scale preload and register-weight buffering remain possible. Last-arrival election must occur after all four waves publish their partials. The final switches only the partial-store hint to plain after retaining non-temporal BF16 output; destination vLLM nt agrees on output but does not supply our reduction protocol.

## M=4096 N=128 K=1280

Destination: `flydsl_bmm_mxfp8_mfma_t64x32x128_w2x2_nb6_sk1_xcd`. Current final: `m4096n128_c12_fin`.

- [`specialized-prologue`](#specialized-prologue) fast path bundling [`preshuffle-to-registers`](#preshuffle-to-registers) (3 K tiles ahead), [`lds-ring`](#lds-ring) (all 5 activation/scale K tiles in LDS), [`lds-read-prefetch`](#lds-read-prefetch), [`prologue-trim`](#prologue-trim) and [`lean-epilogue`](#lean-epilogue) (four 8-byte stores per lane) (current row `m4096n128_c3_fp`).
- [`kernarg-preload-loads`](#kernarg-preload-loads) (beyond FlyDSL): weight K tiles 0–2 issued before the kernel-argument wait (current row `m4096n128_c4_kpl`).
- [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales): weight scales from the compact 32×32 tensor FlyDSL reads, one 40-byte LDS panel per wave (current row `m4096n128_c5_cs`).
- [`scale-preload`](#scale-preload): whole-K token-scale panels (2 × 1280 B) in LDS (current row `m4096n128_c6_sp`).
- [`output-store-hint`](#output-store-hint): plain BF16 output stores (the generated kernel stores non-temporal; FlyDSL's are plain) (current row `m4096n128_c7_st`).
- [`epilogue-trim`](#epilogue-trim): alpha = 1 launch guard, accumulators in VGPRs, fewer wait states (current row `m4096n128_c8_ep`).
- [`mfma-lds-interleave`](#mfma-lds-interleave): each MFMA waits only for its own LDS operands, scales read first (current row `m4096n128_c9_lg`).
- [`weight-sharing-xcd-map`](#weight-sharing-xcd-map): both 64-token tiles of a 32-row weight block on one XCD (FlyDSL's tuned `_xcd` map does the same; its best config does not) (current row `m4096n128_c10_xm`).
- [`wide-output-store`](#wide-output-store): lanes l and l ^ 16 swap halves (`v_permlane16_swap_b32`), 2 × 16-byte stores per lane instead of 4 × 8-byte (current row `m4096n128_c11_ws`).
- [`lds-read-interleave`](#lds-read-interleave) (FlyDSL's form of `lds-read-prefetch`): K tile t+1's LDS reads spread over tile t's MFMAs, one group after each (current row `m4096n128_c12_fin`).

The exact vLLM tile is TL MT32x64x128, four waves (MIWaveGroup [2,2], MIWaveTile [1,2]); the current final is MT32x64x256, two waves ([2,1], [1,4]). DepthU is halved, so the current five-step K loop becomes ten steps and the three/four-step register lookahead and LDS ring must be rescheduled. Each wave has fewer accumulator elements, so the permlane16 swap and two 16-byte stores cannot be copied as written; derive coalesced stores from the four-wave 16x32 mapping. Pairing the two 64-token tiles that share weights on an XCD remains valid. Scale-panel extent stays K/32=40 bytes per compact weight block; token-scale panel addressing changes across the additional token-side wave. The full-K LDS allocation is not inherently blocked, but current immediates and partial lgkm waits depend on the old layout.

## M=5120 N=32 K=2048

Destination: `flydsl_bmm_mxfp8_mfma_t32x32x512_w1x2_nb5_sk1_bd2_nt`. Current final: `short5120_xlds`.

- [`specialized-prologue`](#specialized-prologue) fast path bundling [`preshuffle-to-registers`](#preshuffle-to-registers) (3 K tiles ahead), [`lds-ring`](#lds-ring) (all 8 activation/scale K tiles in LDS, as FlyDSL's `nb5` of 512-K stages), [`lds-read-prefetch`](#lds-read-prefetch), [`prologue-trim`](#prologue-trim) and [`lean-epilogue`](#lean-epilogue) (current row `s5120_c1_fp`).
- [`kernarg-preload-loads`](#kernarg-preload-loads) (beyond FlyDSL): 3 weight K tiles issued before the kernel-argument wait (current row `s5120_c2_kpl`).
- [`AIHPBLAS-5999-compact-scales`](#aihpblas-5999-compact-scales): weight scales from the compact 32×32 tensor, one 64-byte LDS panel per wave (current row `s5120_c3_cs`).
- [`scale-preload`](#scale-preload): whole-K token-scale panel (2 KB) in two LDS-DMA loads (current row `s5120_c4_sp`).
- [`output-store-hint`](#output-store-hint): plain BF16 output stores (FlyDSL's are plain) (current row `s5120_c5_st`).
- [`epilogue-trim`](#epilogue-trim): alpha = 1 launch guard, accumulators in VGPRs, fewer wait states (current row `s5120_c6_ep`).
- [`mfma-lds-interleave`](#mfma-lds-interleave): one partial `lgkmcnt` wait per MFMA, scales read first (current row `s5120_c7_lg`).
- [`prefetch-lookahead`](#prefetch-lookahead): 2 weight K tiles before the kernel-argument wait, weights 4 K tiles ahead (was 3 and 3; FlyDSL's `bd2` of 512-K tiles also keeps 4 of our tiles ahead) (current row `short5120_base`).
- [`activation-lookahead`](#activation-lookahead) (beyond FlyDSL): activation K tiles 0–5 in the prologue, tiles 6 and 7 issued at the waits of K tiles 0 and 1 (current row `short5120_alook`).
- [`cross-tile-lds-prefetch`](#cross-tile-lds-prefetch): K tile t+1's `vmcnt` wait, barrier and LDS reads before K tile t's MFMAs (current row `short5120_xlds`).

vLLM is MT32x32x512, two waves; current final is MT32x32x256, two waves. The desired DepthU512 may be rejected by current subtile LSU/global-read constraints; record the actual generator rejection in task D. This is a generator restriction, not a conceptual restriction on the assembly port. Four DepthU512 iterations replace eight DepthU256 iterations; scale panels double per K tile, register-weight buffering must hold the corresponding twice-sized tile, and cross-tile LDS prefetch/activation lookahead must be retimed. Current lookahead keeps four 256-K tiles ahead, equivalent to two destination 512-K tiles, while all-K activation LDS storage still covers 2048 elements. Compact-scale and whole-K token-scale panels retain their logical extent; update lane offsets and MFMA operand selectors. The specialized prologue, preloaded kernarg loads and alpha=1 epilogue guard all need regenerated immediates and resource counts.
