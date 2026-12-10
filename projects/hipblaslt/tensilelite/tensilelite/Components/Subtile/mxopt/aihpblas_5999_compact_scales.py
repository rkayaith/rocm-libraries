# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native AIHPBLAS-5999-compact-scales emission hooks."""
from tensilelite.Components.Subtile import mxopt

def aihpblas_5999_compact_scales_computeloadsrd_6367(module, stmp, strideF, tc):
    from tensilelite.KernelWriterAssembly import SAddU32, sgpr
    module.add(SAddU32(dst=sgpr("Srd%s+2"%tc),src0=sgpr(stmp+0),src1=strideF,
                       comment="compact full-panel buffer_load limit"))

def aihpblas_5999_compact_scales_assignderivedparameters_2866(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"AIHPBLAS-5999-compact-scales requires the native kernarg-preload chain")
    return True

def aihpblas_5999_compact_scales_validatemxblock128arch_256():

    return False

def aihpblas_5999_compact_scales_emitgeneratedprologue_109(fields):
    fields.append(('StridesMXSA',40))

def aihpblas_5999_compact_scales_scalelocaladdresses_161(m, v):
    from rocisa.instruction import VLShiftRightB32
    from rocisa.container import vgpr
    m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=4,src=vgpr(v)))

def aihpblas_5999_compact_scales_scaleglobaladdresses_105(m, reg):
    from rocisa.instruction import SMovB32, VAndB32
    from rocisa.container import sgpr, vgpr
    m.add(SMovB32(dst=sgpr('StridesMXSA'),src=40))
    m.add(VAndB32(dst=vgpr(reg),src0=0,src1=vgpr('Serial')))

def aihpblas_5999_compact_scales_applyldslayout_282(kernel, layout, writer):
    panel=5*int(layout.totalSize)
    writer._mxfp8ExactLdsOffsets={"A":layout.offsets["A"],"B":layout.offsets["B"],"MXSA":panel,"MXSB":layout.offsets["MXSB"]}
    kernel["LdsNumBytes"]=max(kernel["LdsNumBytes"],panel+2048)

def aihpblas_5999_compact_scales_applyldslayout_294(kernel, layout, writer):
    panelBase=5*int(layout.totalSize)
    writer._mxfp8ExactLdsOffsets={"A":layout.offsets["A"],"B":layout.offsets["B"],"MXSA":panelBase,"MXSB":panelBase+2048 if mxopt.enabled(kernel, "scale-preload") else layout.offsets["MXSB"]}
    kernel["LdsNumBytes"]=max(kernel["LdsNumBytes"],panelBase+(6144 if mxopt.enabled(kernel, "scale-preload") else 2048))
    if mxopt.enabled(kernel, 'scale-preload'): mxopt.scale_preload.scale_preload_applyldslayout_300(kernel, layout, writer)

def aihpblas_5999_compact_scales_emit_scale_fix_410(module, r, self, ti):
    from tensilelite.Components.Subtile.InstructionEmitter import VAndB32, VLShiftLeftB32, VLShiftRightB32, vgpr
    shift = ti.scalePermSelVgpr
    if mxopt.enabled(self.kernel, 'aligned-scale-reads') and getattr(self, '_mxfp8FixedTile', None) is not None: shift = mxopt.aligned_scale_reads.aligned_scale_reads_emit_scale_fix_412(self)
    else:
        module.add(VAndB32(dst=vgpr(shift),src0=3,src1=vgpr(ti.sharedVgprLROffset[0])))
        module.add(VLShiftLeftB32(dst=vgpr(shift),shiftHex=3,src=vgpr(shift)))
    for half in range(2):
        module.add(VLShiftRightB32(dst=vgpr(r+half),shiftHex=vgpr(shift),src=vgpr(r+half),
                                  comment='compact scale lane-byte selector'))

def aihpblas_5999_compact_scales_emit_lr_350(module, ti, vdst):
    from tensilelite.Components.Subtile.InstructionEmitter import DSLoadB32, DSModifiers, VAndB32, vgpr
    address = ti.scalePermSelVgpr
    module.add(VAndB32(dst=vgpr(address),src0="0xfffffffc",
                      src1=vgpr(ti.sharedVgprLROffset[0])))
    for kStep in range(2):
        module.add(DSLoadB32(dst=vgpr(vdst+kStep),src=vgpr(address),
            ds=DSModifiers(offset=4*kStep),comment='aligned compact K-half scale group'))

