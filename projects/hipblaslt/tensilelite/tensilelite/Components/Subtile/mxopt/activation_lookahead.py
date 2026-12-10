# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native activation-lookahead emission hooks."""
from tensilelite.Components.Subtile import mxopt

def activation_lookahead_assignderivedparameters_2860(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"activation-lookahead requires the exact native scale-preload ring")
    return True

def activation_lookahead_populate_1102(em, tile):
    tile += 1
    if tile >= 5:
        em.instructions = []
    return tile

def activation_lookahead_emitmxfp8fixedfivetiles_7806(module, self, writer):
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
            from rocisa.instruction import BufferLoadB128
            writer._mxfp8Issued.extend(('B',2,gr.tiles.subIterK_start) for i in insts if isinstance(i,BufferLoadB128))
    emitter._mxfp8BSeedStage=None


from tensilelite.Components.Subtile.LogicalScheduler import GRIncOp, MFMATileRange, GRPlacement
def activation_lookahead_emit_seed(self, writer, kernel, record=False):
    from rocisa.code import Module
    from rocisa.instruction import BufferLoadB128
    module=Module('native third activation stage before preloop frontier')
    emitter=self._emitter
    emitter._mxfp8WholeK=True
    for inst in emitter.emit_gr_inc(GRIncOp(tensor='B')):
        module.add(inst)
    emitter._mxfp8WholeK=False
    emitter._mxfp8BSeedStage=2
    for gr in self._make_gr_all_tensors(2, {
            'A': MFMATileRange(0,self.config.numSubIterK,0,self.config.numMFMATilesM),
            'B': MFMATileRange(0,self.config.numSubIterK,0,self.config.numMFMATilesN)}):
        if isinstance(gr,GRPlacement) and gr.tensor=='B':
            for inst in emitter.emit_gr(gr):
                module.add(inst)
                if record and isinstance(inst,BufferLoadB128):
                    writer._mxfp8Requests[id(inst)]=(inst,('B',2,gr.tiles.subIterK_start))
    emitter._mxfp8BSeedStage=None
    if mxopt.enabled(kernel, 'prefetch-lookahead'): mxopt.prefetch_lookahead.prefetch_lookahead_emitmxfp8activationseed_7772(kernel, module, writer)
    return module

