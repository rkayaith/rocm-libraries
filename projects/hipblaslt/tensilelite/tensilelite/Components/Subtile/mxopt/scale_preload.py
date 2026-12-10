# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native scale-preload emission hooks."""
from tensilelite.Components.Subtile import mxopt

from rocisa.code import Module
from rocisa.container import sgpr,vgpr,mgpr,MUBUFModifiers
from rocisa.instruction import (SMovB32, VAndB32, VLShiftLeftB32, VLShiftRightB32,
    VAddU32, BufferLoadB32, BufferLoadB128, SNop)
from tensilelite.Components.Subtile.mxopt.common import common_lds_offset
def scale_preload_assignderivedparameters_2863(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"scale-preload requires native compact scales")
    return True

def scale_preload_emitpanelreadbases_70(module, wave, writer):
    from rocisa.instruction import VAddU32
    from rocisa.container import vgpr
    sb=writer.states.mxsb.tileInfo.sharedVgprLROffset[0]
    module.add(VAddU32(dst=vgpr(sb),src0=vgpr(sb),src1=vgpr(wave)))

def scale_preload_emitn128panels_98(SAddU32, SLShiftLeftB32, m, st, v, writer):
    from rocisa.instruction import BufferLoadB128, SNop, VAddU32, VLShiftLeftB32
    from rocisa.container import MUBUFModifiers, mgpr, sgpr, vgpr
    from tensilelite.Components.Subtile.mxopt.common import common_lds_offset
    from rocisa.instruction import VMulU32U24
    m.add(VLShiftLeftB32(dst=vgpr(v),shiftHex=2,src=vgpr(v)))
    m.add(VMulU32U24(dst=vgpr(v+1),src0=1280,src1=vgpr(v+1)))
    m.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(v+1)))
    m.add(SLShiftLeftB32(dst=sgpr(st.idx+1),src=sgpr(st.idx),shiftHex=11))
    m.add(SAddU32(dst=mgpr(0),src0=sgpr(st.idx+1),src1=common_lds_offset(writer,"MXSB")))
    m.add(SNop(0))
    for off in (0,1024):
        m.add(BufferLoadB128(dst=None,vaddr=vgpr(v),saddr=sgpr(writer.sgprs["SrdMXSB"],4),soffset=0,mubuf=MUBUFModifiers(offen=True,lds=True,offset12=off)))
        writer._mxfp8PreloadedRequests.append(("SB",0,0))

def scale_preload_mxscalegroupstride_156(size):
    size=max(size,2048)
    return size

def scale_preload_applyldslayout_300(kernel, layout, writer):
    writer._mxfp8ExactLdsOffsets={"A":49152,"B":8192,"MXSA":4096,"MXSB":0}
    writer._mxfp8ExactABStageStride=8192
    kernel["LdsNumBytes"]=max(int(layout.totalSize*kernel["NumLdsBlk"]),90112)

def scale_preload_applyldslayout_275(kernel, writer):
    writer._mxfp8ExactLdsOffsets={"A":98304,"B":16384,"MXSA":4096,"MXSB":0}
    writer._mxfp8ExactABStageStride=8192
    writer._mxfp8ExactBStageStride=16384
    kernel["LdsNumBytes"]=max(kernel["LdsNumBytes"],139264)

def scale_preload_emit_lr_341(kGroupIdx, scaleGroupIdx):
    dsOffset=scaleGroupIdx*2048+kGroupIdx*256
    return dsOffset

def scale_preload_emit_gr_inc_611():
    return []


from .common import common_lds_offset
