# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native activation-lookahead emission hooks."""

from rocisa.code import Module
from rocisa.instruction import BufferLoadB128
from tensilelite.Components.Subtile import mxopt
from tensilelite.Components.Subtile.LogicalScheduler import GRIncOp, MFMATileRange, GRPlacement


def activation_lookahead_reject_missing_scale_ring(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"activation-lookahead requires the exact native scale-preload ring")
    return True

def activation_lookahead_advance_activation_stage(em, tile, kernel):
    tile += 4 if mxopt.common.common_has_eight_stage_schedule(kernel) else 1
    if tile >= mxopt.common.common_k_stages(kernel):
        em.instructions = []
    return tile

def activation_lookahead_load_third_activation_stage(module, self, writer):
    from tensilelite.Components.Subtile.LogicalScheduler import GRIncOp, GRPlacement, MFMATileRange
    emitter=self._emitter
    emitter._mxfp8WholeK=True
    for inst in emitter.emit_gr_inc(GRIncOp(tensor='B')):
        module.add(inst)
    emitter._mxfp8WholeK=False
    emitter._mxfp8BSeedStage=2
    for gr in self._make_gr_all_tensors(2, {'A': MFMATileRange(0,self.config.numSubIterK,0,self.config.numMFMATilesM), 'B': MFMATileRange(0,self.config.numSubIterK,0,self.config.numMFMATilesN)}):
        if isinstance(gr,GRPlacement) and gr.tensor=='B':
            insts=emitter.emit_gr(gr)
            for inst in insts:
                module.add(inst)
            writer._mxfp8Issued.extend(('B',2,gr.tiles.subIterK_start) for i in insts if isinstance(i,BufferLoadB128))
    emitter._mxfp8BSeedStage=None


def activation_lookahead_build_activation_seed(self, writer, kernel, record=False):
    module=Module('native third activation stage before preloop frontier')
    emitter=self._emitter
    for tile in range(2,6 if mxopt.common.common_has_eight_stage_schedule(kernel) else 3):
        emitter._mxfp8WholeK=True
        for inst in emitter.emit_gr_inc(GRIncOp(tensor='B')):
            module.add(inst)
        emitter._mxfp8WholeK=False
        emitter._mxfp8BSeedStage=tile
        for gr in self._make_gr_all_tensors(tile, {
                'A': MFMATileRange(0,self.config.numSubIterK,0,self.config.numMFMATilesM),
                'B': MFMATileRange(0,self.config.numSubIterK,0,self.config.numMFMATilesN)}):
            if isinstance(gr,GRPlacement) and gr.tensor=='B':
                for inst in emitter.emit_gr(gr):
                    module.add(inst)
                    if record and isinstance(inst,BufferLoadB128):
                        writer._mxfp8Requests[id(inst)]=(inst,('B',tile,gr.tiles.subIterK_start))
        emitter._mxfp8BSeedStage=None
    if mxopt.enabled(kernel, 'prefetch-lookahead'):
        mxopt.prefetch_lookahead.prefetch_lookahead_fill_final_weight_window(kernel, module, writer)
    return module


def activation_lookahead_validate_dependencies(printRejectionReason, state):
    """Select the reject missing scale ring path."""
    return (mxopt.enabled(
        state,
        'activation-lookahead',
    ) and (not mxopt.enabled(
        state,
        'scale-preload',
    ))) and mxopt.activation_lookahead.activation_lookahead_reject_missing_scale_ring(
            printRejectionReason,
            state,
        )


def activation_lookahead_advance_activation_stage_applies(role, fixed):
    """Select advance activation stage for this schedule."""
    return role == 'B' and fixed is not None


def activation_lookahead_load_third_activation_stage_applies(kernel):
    """Select load third activation stage for this schedule."""
    return not mxopt.enabled(kernel, 'preshuffle-to-registers')
