# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Dependencies of the exact executable chains, keyed by descriptor shape and row."""
def required(shape,label):
 if label in ['initm32_base','inits1792_base']:
  return 'last-arrival-splitk and parallel-reload use this MT32x32x256 four-way split-K launch, per-split partial buffers and arrival protocol. The tuned DU512 launch has a different K partition; this base introduces the required partition before replacing its generic reduction.'
 if label=='initm128_base':
  return 'last-arrival-splitk, arrival-signal and data-flag-split-exchange use four waves, MT64x64x256 and this four-way K partition. The tuned one-wave DU512 kernel does not have those wave-owned reduction panels; the base establishes them before the reduction changes.'
 if label=='base' and shape=='32_2048_5120':
  return 'preshuffle-to-registers and weight-prefetch-lookahead use the two-wave MT32x32x256 register-weight tile and eight 256-K tiles. The tuned one-wave DU512 tile has a different MFMA operand assignment and four K tiles; the base selects the required operand map.'
 if label=='base' and shape=='128_1280_4096':
  return 'preshuffle-to-registers, wide-output-store and weight-sharing-xcd-map use two waves arranged along weight rows (MIWaveTile [1,4], MIWaveGroup [2,1]); the faster tuned tile arranges the waves along tokens ([2,2], [1,2]). This base establishes the register operand and output mapping those later kernels consume.'
 if label=='b512_c00':
  return 'preshuffle-to-registers, wide-output-store and wide-row-activation-copies use this four-wave MT64x48x256 tile, matching FlyDSL token/weight orientation. The tuned MT32x64 tile has a different lane map and token-copy footprint. The later handwritten three-copy-per-wave loop and whole-line stores retain this base map.'
 if label in ['preshuffle_lds']:
  return 'preshuffle-to-registers consumes the same COL16_4R16 byte layout established here. This row changes global weight addressing while keeping LDS delivery; the following row removes LDS delivery using that blocked layout. Keeping the layout row separates its cost from the register-delivery gain, as explicitly required.'
 if label=='k_loop_unroll_full':
  return 'specialized-prologue jumps directly to the fixed five-K-tile split body, with constant tile waits and stage offsets. That body must exist before its generic entry is replaced. The specialized child and all subsequent kernels retain the straight-line body; the separate row exposes the cost of creating it under the generic entry.'
 if label=='specialized_preload_entry':
  return 'kernarg-preload-loads requires the guarded closed-form weight SRD and lane offsets at the hardware-preload entry before the scalar argument wait. The predecessor specializes only the SMEM-load entry and cannot issue those early weights. The next row moves only the first three weight loads ahead of the wait.'
 if label=='lookahead_only':
  return 'entry-fill retunes the initial fill of this three-tile VGPR weight window to two early tiles and the activation/weight issue order. Its gain depends on the window already being present; the unchanged final source uses both. The two explicitly separate steps expose the window cost before the fill recovers it.'
 if label=='short5120_alook':
  return 'cross-tile-lds-prefetch reads activation tile t+1 before tile t MFMAs. This row issues tiles 0-5 at entry and tiles 6-7 at earlier tile waits; the consumer needs those future activation copies issued before its moved vmcnt wait and availability barrier. The emitted cross-tile schedule retains these issue points.'
 if label=='ring_step' and shape=='128_1280_4096':
  return 'mfma-lds-interleave and lds-read-interleave use fixed whole-K operand/scale stages prefilled before tile 0. Their partial waits and next-tile reads refer to those distinct already-issued stages. The generated two-stage PGR2 body does not provide that stage-address/availability contract; this row establishes it before the lean store and subsequent scheduling steps.'
 if label=='decoupled_barriers' and shape=='2048_5120_1152':
  return 'lds-read-prefetch and prefetch-lookahead are emitted on this one-barrier-per-tile handwritten two-stage loop. Their next-tile operand register set and three-buffer weight window use its alternating-stage and issue/availability contract; the generated loop does not have that contract. The later wider weight window recovers the exposed one-tile schedule cost.'
 if label=='lds_read_prefetch_only' and shape=='2048_5120_1152':
  return 'prefetch-lookahead widens the weight window while retaining this next-tile LDS operand register set and alternating-stage read schedule. The exact later emitter consumes those prefetched operands; current-tile reads require a different loop schedule.'
 if label=='n2048b-final1_d':
  return 'whole-line-output-store and the subsequent handwritten K-loop emitters replace the direct epilogue staging region and branch to it from the last K iteration. They consume this direct entry and bounded last-token-tile contract; the original generated guarded post-loop dispatch is a different entry path.'
 if label=='lean_epilogue' and shape=='2048_5120_1152':
  return 'wide-output-store pairs the two lean-converted 16-row accumulator subtiles using lane swaps. It consumes the packed BF16 register pairs introduced here; the generated output epilogue has a different conversion/store sequence.'
 if label=='coalesced_lds_reuse':
  return 'cross-tile-lds-prefetch moves next-tile A0-A3 reads into partition 2 and reuses the existing operand registers. All current-tile A5-A7 reads must finish before overwrite, under the single reuse barrier introduced here. Its source transformation starts from this coalesced staging order.'
 if label=='n25600_spre':
  return 'prefetch-lookahead enlarges the activation ring to six stages while relocating the whole-K activation-scale panel outside the refill stages. Its stage addresses and scale reads use this persistent panel; the preceding per-tile scale issue requires different stage/weight wait accounting.'
 raise KeyError((shape,label))
