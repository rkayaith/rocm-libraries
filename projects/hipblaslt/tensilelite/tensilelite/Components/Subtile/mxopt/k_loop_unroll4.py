# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native k-loop-unroll4 emission hooks."""

from rocisa.code import Label, Module
from rocisa.container import sgpr
from rocisa.instruction import SBranch, SCBranchSCC0, SCmpEQU32, SSubU32
from tensilelite.Components.Subtile import mxopt




def k_loop_unroll4_clear_one_wave_row_partition(module, rowOffset):
    from tensilelite.Components.Subtile.SubtileGREmit import VMovB32, vgpr
    module.add(VMovB32(dst=vgpr(rowOffset),src=0,comment="native one-wave row partition"))
    return

def k_loop_unroll4_initialize_data_stage_bases(module, writer):
    from tensilelite.Components.Subtile.SubtileGREmit import SMovB32, sgpr
    for tc,base in (("A",0),("B",writer.ldsStartOffsetB)):
      module.add(SMovB32(dst=sgpr("LocalWriteBaseAddr"+tc),src=base))
      module.add(SMovB32(dst=sgpr("Swap"+tc),src=base^(base+writer.ldsTotalSize)))
    return module

def k_loop_unroll4_initialize_scale_stage_bases(module, writer):
    from tensilelite.Components.Subtile.SubtileScaleEmit import SMovB32, sgpr
    for tc,base in (("MXSA",writer.ldsStartOffsetMXSA),("MXSB",writer.ldsStartOffsetMXSB)):
      module.add(SMovB32(dst=sgpr("LocalWriteBaseAddr"+tc),src=base))
      module.add(SMovB32(dst=sgpr("Swap"+tc),src=base^(base+writer.ldsTotalSize)))
    return module

def k_loop_unroll4_clear_one_wave_scale_partition(module, tiA_, tiB_):
    from tensilelite.Components.Subtile.SubtileScaleEmit import VMovB32, vgpr
    for ti in (tiA_,tiB_):
      module.add(VMovB32(dst=vgpr(ti.sharedVgprLROffset[0]),src=0,comment="native one-wave scale partition"))


def k_loop_unroll4_append_fixed_k_tiles(endLabel, kernel, module, plsin, plsinFusedExitLabel, self, writer):
    module.add(mxopt.k_loop_unroll4.k_loop_unroll4_build_fixed_k_tiles(self, writer, kernel, endLabel,
                                           plsinFusedExitLabel if plsin else None))


def k_loop_unroll4_build_fixed_k_tiles(self, writer, kernel, endLabel, fusedExitLabel):
    """Unroll one exact five-tile owner using the native scheduler and store.

    The ordinary preloop has already issued its native PGR2 requests and
    populated its PLR tiles. Reuse every emitted dependency atom; only
    replace the loop-back control with three consecutive mainloop copies.
    Other launch shapes keep the original mainloop and tail paths below.
    """

    stages=mxopt.common.common_k_stages(kernel)
    module = Module("Mxfp8FixedFiveTiles")
    fallback = (writer._mxfp8FixedFallbackLabel if mxopt.enabled(kernel, "lds-ring")
                else Label(writer.labels.getNameInc("Mxfp8FixedFiveFallback"), ""))
    checks = ([("Mxfp8EarlyA",1)] if mxopt.enabled(kernel, "kernarg-preload-loads")
              else [("LoopCounterL", stages), ("StreamKLocalStart", 0),
                    ("StreamKLocalEnd", stages), ("SizeI", kernel.get("MxDescriptorM",4096)),
                    ("SizeJ", kernel.get("MxDescriptorN",32)), ("SizesSum", mxopt.common.common_exact_shape_k(kernel))])
    for name, value in ([] if mxopt.enabled(kernel, "lds-ring") else checks):
        module.add(SCmpEQU32(src0=sgpr(name), src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    ring = mxopt.enabled(kernel, "lds-ring")
    main, ngll, nll = ((self._mxfp8RingMain, self._mxfp8RingNgll, self._mxfp8RingNll)
                       if ring else (self._emitted_per_unroll, self._ngll_per_unroll, self._nll_per_unroll))
    if (mxopt.enabled(kernel, 'activation-lookahead')
        and mxopt.activation_lookahead.activation_lookahead_load_third_activation_stage_applies(kernel)
    ):
        mxopt.activation_lookahead.activation_lookahead_load_third_activation_stage(module, self, writer)
    # Native preloop leaves GR bases at stage 1; each fixed body's
    # native GR advance selects stage 2, then 3, then 4.
    for tile in range(stages-2):
        ui = tile % self.unroll_factor
        body=self._emitLoop(writer, kernel, "MXFP8_FIXED_MAIN_%u" % tile,
                                  self._mxfp8EarlyMain[tile] if ring else main[ui])
        if mxopt.enabled(kernel, 'cross-tile-lds-prefetch'):
            body = mxopt.cross_tile_lds_prefetch.cross_tile_lds_prefetch_insert_next_weight_half(body, tile, writer)
        module.add(body)
        module.add(SSubU32(dst=sgpr("LoopCounterL"), src0=sgpr("LoopCounterL"), src1=1))
    ngll_ui = (stages-2) % self.unroll_factor
    nll_ui = (stages-1) % self.unroll_factor
    writer._mxfp8FixedStoreOwner=True
    body=self._emitNgllMaybeFused(writer, kernel, "MXFP8_FIXED_NGLL",ngll[ngll_ui])
    if mxopt.enabled(kernel, 'cross-tile-lds-prefetch'):
        mxopt.cross_tile_lds_prefetch.cross_tile_lds_prefetch_append_final_weight_half(body, writer)
    module.add(body)
    module.add(self._emitNllMaybeFused(writer, kernel, "MXFP8_FIXED_NLL",
                                      nll[nll_ui],
                                      fusedExitLabel=fusedExitLabel,
                                      unroll_iter=nll_ui))
    writer._mxfp8FixedStoreOwner=False
    module.add(SBranch(labelName=endLabel.getLabelName()))
    module.add(fallback)
    if mxopt.enabled(kernel, 'mfma-lds-interleave'):
        module = mxopt.mfma_lds_interleave.mfma_lds_interleave_relax_operand_waits(kernel, module)
    return module


def k_loop_unroll4_validate_exact_geometry(printRejectionReason, state):
    """Select the assign derived parameters path."""
    return (mxopt.enabled(
        state,
        'k-loop-unroll4',
    ) or mxopt.enabled(
        state,
        'specialized-prologue',
    )) and mxopt.specialized_prologue.specialized_prologue_can_assign_derived_parameters(
            printRejectionReason,
            state,
        )


def k_loop_unroll4_can_apply_wave_partitionlr_offset(kernel):
    """Select the initialize scale stage bases path."""
    return kernel['NumThreads'] == kernel['WavefrontSize']


def k_loop_unroll4_can_skip_one_wave_barrier(self):
    """Select the emit sync path."""
    return self.kernel['NumThreads'] == self.kernel['WavefrontSize'] and (getattr(self, '_mxfp8FixedTile', None) is not None or getattr(self, '_mxfp8AcceptedPreloop', False))
