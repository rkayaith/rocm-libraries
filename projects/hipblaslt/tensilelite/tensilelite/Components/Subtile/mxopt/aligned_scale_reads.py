# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native aligned-scale-reads emission hooks."""
from tensilelite.Components.Subtile import mxopt

def aligned_scale_reads_defineandresources_4011(self):
    self._mxfp8ScaleAddress=self.vgprPool.checkOut(2,tag='mxfp8AlignedScaleGroup')

def aligned_scale_reads_assignderivedparameters_2845(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"aligned-scale-reads requires native cross-tile prefetch")
    return True

def aligned_scale_reads_emitpanelreadbases_75(module, v, writer):
    from rocisa.instruction import VAndB32, VLShiftLeftB32
    from rocisa.container import vgpr
    addr=writer._mxfp8ScaleAddress
    module.add(VAndB32(dst=vgpr(addr),src0="0xfffffffc",src1=vgpr(v)))
    module.add(VAndB32(dst=vgpr(addr+1),src0=3,src1=vgpr(v)))
    module.add(VLShiftLeftB32(dst=vgpr(addr+1),shiftHex=3,src=vgpr(addr+1)))

def aligned_scale_reads_emit_scale_fix_412(self):
    shift=self.writer._mxfp8ScaleAddress+1
    return shift

def aligned_scale_reads_emit_lr_346(module, placement, self, vdst):
    from tensilelite.Components.Subtile.InstructionEmitter import DSModifiers, vgpr
    from rocisa.instruction import DSLoadB64
    tile=(getattr(self,'_mxfp8FixedTile',None) or 0)+placement.mtIteration
    module.add(DSLoadB64(dst=vgpr(vdst,2),src=vgpr(self.writer._mxfp8ScaleAddress),ds=DSModifiers(offset=tile*8),comment='hoisted aligned compact K-half pair'))

def aligned_scale_reads_mainloop_1772(writer):
    writer.vgprPool.checkIn(writer._mxfp8ScaleAddress)

