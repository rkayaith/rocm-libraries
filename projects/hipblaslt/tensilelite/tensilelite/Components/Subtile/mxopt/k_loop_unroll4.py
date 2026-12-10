# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native k-loop-unroll4 emission hooks."""
from tensilelite.Components.Subtile import mxopt


def k_loop_unroll4_applywavepartitionlroffset_259():
    return

def k_loop_unroll4_grcomputerowpartition_legacy_801(module, rowOffset):
    from tensilelite.Components.Subtile.SubtileGREmit import VMovB32, vgpr
    module.add(VMovB32(dst=vgpr(rowOffset),src=0,comment="native one-wave row partition"))
    return

def k_loop_unroll4_globalreaddtlinitcommonsgpr_legacy_1844(module, writer):
    from tensilelite.Components.Subtile.SubtileGREmit import SMovB32, sgpr
    for tc,base in (("A",0),("B",writer.ldsStartOffsetB)):
      module.add(SMovB32(dst=sgpr("LocalWriteBaseAddr"+tc),src=base))
      module.add(SMovB32(dst=sgpr("Swap"+tc),src=base^(base+writer.ldsTotalSize)))
    return module

def k_loop_unroll4_globalreadscaleswizzleddtlinitcommonsgpr_842(module, writer):
    from tensilelite.Components.Subtile.SubtileScaleEmit import SMovB32, sgpr
    for tc,base in (("MXSA",writer.ldsStartOffsetMXSA),("MXSB",writer.ldsStartOffsetMXSB)):
      module.add(SMovB32(dst=sgpr("LocalWriteBaseAddr"+tc),src=base))
      module.add(SMovB32(dst=sgpr("Swap"+tc),src=base^(base+writer.ldsTotalSize)))
    return module

def k_loop_unroll4_lratileassignmentscaleswizzled_legacy_647(module, tiA_, tiB_):
    from tensilelite.Components.Subtile.SubtileScaleEmit import VMovB32, vgpr
    for ti in (tiA_,tiB_):
      module.add(VMovB32(dst=vgpr(ti.sharedVgprLROffset[0]),src=0,comment="native one-wave scale partition"))

def k_loop_unroll4_emit_sync_546():
    return []

def k_loop_unroll4_emitmainandexitloops_7958(endLabel, kernel, module, plsin, plsinFusedExitLabel, self, writer):
    module.add(mxopt.k_loop_unroll4.k_loop_unroll4_emit_fixed_tiles(self, writer, kernel, endLabel,
                                           plsinFusedExitLabel if plsin else None))


from tensilelite.Components.Subtile.LogicalScheduler import GRIncOp, MFMATileRange, GRPlacement
def k_loop_unroll4_emit_fixed_tiles(self, writer, kernel, endLabel, fusedExitLabel):
    """Unroll one exact five-tile owner using the native scheduler and store.

    The ordinary preloop has already issued its native PGR2 requests and
    populated its PLR tiles. Reuse every emitted dependency atom; only
    replace the loop-back control with three consecutive mainloop copies.
    Other launch shapes keep the original mainloop and tail paths below.
    """
    from rocisa.code import Module, Label
    from rocisa.container import sgpr
    from rocisa.instruction import SCmpEQU32, SCBranchSCC0, SSubU32, SBranch, SAddU32

    module = Module("Mxfp8FixedFiveTiles")
    fallback = (writer._mxfp8FixedFallbackLabel if mxopt.enabled(kernel, "lds-ring")
                else Label(writer.labels.getNameInc("Mxfp8FixedFiveFallback"), ""))
    checks = ([("Mxfp8EarlyA",1)] if mxopt.enabled(kernel, "kernarg-preload-loads")
              else [("LoopCounterL", 5), ("StreamKLocalStart", 0),
                    ("StreamKLocalEnd", 5), ("SizeI", kernel.get("MxDescriptorM",4096)),
                    ("SizeJ", kernel.get("MxDescriptorN",32)), ("SizesSum", 1280)])
    for name, value in ([] if mxopt.enabled(kernel, "lds-ring") else checks):
        module.add(SCmpEQU32(src0=sgpr(name), src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    ring = mxopt.enabled(kernel, "lds-ring")
    main, ngll, nll = ((self._mxfp8RingMain, self._mxfp8RingNgll, self._mxfp8RingNll)
                       if ring else (self._emitted_per_unroll, self._ngll_per_unroll, self._nll_per_unroll))
    if mxopt.enabled(kernel, 'activation-lookahead') and (not mxopt.enabled(kernel, 'preshuffle-to-registers')): mxopt.activation_lookahead.activation_lookahead_emitmxfp8fixedfivetiles_7806(module, self, writer)
    # Native preloop leaves GR bases at stage 1; each fixed body's
    # native GR advance selects stage 2, then 3, then 4.
    for tile in range(3):
        ui = tile % self.unroll_factor
        body=self._emitLoop(writer, kernel, "MXFP8_FIXED_MAIN_%u" % tile,
                                  self._mxfp8EarlyMain[tile] if ring else main[ui])
        if mxopt.enabled(kernel, 'cross-tile-lds-prefetch'): body = mxopt.cross_tile_lds_prefetch.cross_tile_lds_prefetch_emitmxfp8fixedfivetiles_7829(body, tile, writer)
        module.add(body)
        module.add(SSubU32(dst=sgpr("LoopCounterL"), src0=sgpr("LoopCounterL"), src1=1))
    ngll_ui = 3 % self.unroll_factor
    nll_ui = 4 % self.unroll_factor
    writer._mxfp8FixedStoreOwner=True
    body=self._emitNgllMaybeFused(writer, kernel, "MXFP8_FIXED_NGLL",ngll[ngll_ui])
    if mxopt.enabled(kernel, 'cross-tile-lds-prefetch'): mxopt.cross_tile_lds_prefetch.cross_tile_lds_prefetch_emitmxfp8fixedfivetiles_7838(body, writer)
    module.add(body)
    module.add(self._emitNllMaybeFused(writer, kernel, "MXFP8_FIXED_NLL",
                                      nll[nll_ui],
                                      fusedExitLabel=fusedExitLabel,
                                      unroll_iter=nll_ui))
    writer._mxfp8FixedStoreOwner=False
    module.add(SBranch(labelName=endLabel.getLabelName()))
    module.add(fallback)
    if mxopt.enabled(kernel, 'mfma-lds-interleave'): module = mxopt.mfma_lds_interleave.mfma_lds_interleave_emitmxfp8fixedfivetiles_7850(kernel, module)
    return module


from .common import common_issue_spacing
