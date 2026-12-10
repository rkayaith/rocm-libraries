# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native scale-preload emission hooks."""
from rocisa.instruction import SAddU32
from rocisa.instruction import SLShiftLeftB32

from tensilelite.Components.Subtile import mxopt


def scale_preload_reject_missing_compact_scales(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"scale-preload requires native compact scales")
    return True

def scale_preload_add_scale_wave_offset(module, wave, writer):
    from rocisa.instruction import VAddU32
    from rocisa.container import vgpr
    sb=writer.states.mxsb.tileInfo.sharedVgprLROffset[0]
    module.add(VAddU32(dst=vgpr(sb),src0=vgpr(sb),src1=vgpr(wave)))

def scale_preload_load_n128_activation_scales(m, st, v, writer):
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

def scale_preload_scale_panel_stride(size):
    size=max(size,2048)
    return size

def scale_preload_place_m8192_stage_layout(kernel, layout, writer):
    writer._mxfp8ExactLdsOffsets={"A":49152,"B":8192,"MXSA":4096,"MXSB":0}
    writer._mxfp8ExactABStageStride=8192
    kernel["LdsNumBytes"]=max(int(layout.totalSize*kernel["NumLdsBlk"]),90112)

def scale_preload_place_n128_stage_layout(kernel, writer):
    writer._mxfp8ExactLdsOffsets={"A":98304,"B":16384,"MXSA":4096,"MXSB":0}
    writer._mxfp8ExactABStageStride=8192
    writer._mxfp8ExactBStageStride=16384
    kernel["LdsNumBytes"]=max(kernel["LdsNumBytes"],139264)

def scale_preload_scale_panel_read_offset(kGroupIdx, scaleGroupIdx):
    dsOffset=scaleGroupIdx*2048+kGroupIdx*256
    return dsOffset



def scale_preload_validate_dependencies(printRejectionReason, state):
    """Select the reject missing compact scales path."""
    return (mxopt.enabled(
        state,
        'scale-preload',
    ) and (not mxopt.enabled(
        state,
        'AIHPBLAS-5999-compact-scales',
    ))) and mxopt.scale_preload.scale_preload_reject_missing_compact_scales(
            printRejectionReason,
            state,
        )


def scale_preload_can_scale_panel_stride(tileInfo):
    """Select the scale panel stride path."""
    return tileInfo.tc == 'MXSB'






def scale_preload_can_scale_panel_read_offset(tensor, self):
    """Select the scale panel read offset path."""
    return tensor == 'SB' and self.kernel.get('MxDescriptorN', 32) == 128 and getattr(self, '_mxfp8WholeK', False)


def scale_preload_add_scale_wave_offset_applies(writer):
    """Select add scale wave offset for this schedule."""
    return writer.states.kernel.get('MxDescriptorN', 32) == 32
