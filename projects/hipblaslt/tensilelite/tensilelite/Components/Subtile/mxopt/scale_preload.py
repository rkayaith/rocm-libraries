# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native scale-preload emission hooks."""
from rocisa.code import Module
from rocisa.instruction import VAndB32, VLShiftRightB32, VReadfirstlaneB32, SMulI32, SMovB32, BufferLoadB32
from rocisa.container import DSModifiers
from rocisa.instruction import DSLoadB32
from rocisa.instruction import SAddCU32, SAddU32, SCmpEQU32, SCSelectB32
from rocisa.instruction import SLShiftLeftB32

from rocisa.container import MUBUFModifiers, mgpr, sgpr, vgpr
from rocisa.instruction import BufferLoadB128, SNop, VAddU32, VLShiftLeftB32, VMulU32U24
from tensilelite.Components.Subtile import mxopt


from tensilelite.Components.Subtile.mxopt.common import common_lds_offset

def scale_preload_reject_missing_compact_scales(printRejectionReason, state):
    # Import cycle: Solution -> mxopt.common -> Solution.
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"scale-preload requires native compact scales")
    return True

def scale_preload_add_scale_wave_offset(module, wave, writer):
    sb=writer.states.mxsb.tileInfo.sharedVgprLROffset[0]
    module.add(VAddU32(dst=vgpr(sb),src0=vgpr(sb),src1=vgpr(wave)))

def scale_preload_load_n128_activation_scales(m, st, v, writer):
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
    stages=mxopt.common.common_k_stages(kernel)
    writer._mxfp8ExactLdsOffsets={"A":(stages+1)*8192,"B":8192,"MXSA":4096,"MXSB":0}
    writer._mxfp8ExactABStageStride=8192
    kernel["LdsNumBytes"]=max(int(layout.totalSize*kernel["NumLdsBlk"]),(2*stages+1)*8192)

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
    if mxopt.variant(state, "scale-preload") == "n512":
        return False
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
    return tensor == 'SB' and mxopt.common.common_has_n128_output(self.kernel) and getattr(self, '_mxfp8WholeK', False)


def scale_preload_add_scale_wave_offset_applies(writer):
    """Select add scale wave offset for this schedule."""
    return mxopt.common.common_has_n32_output(writer.states.kernel)


def scale_preload_mt128_panel(writer,read_address,origin=66560):
    scale_preload_module=Module('scale_preload_mt128_panel')
    scale_preload_module.add(SMovB32(dst=sgpr('SrdMXSB'),src=sgpr('AddressMXSB')))
    scale_preload_module.add(SMovB32(dst=sgpr('SrdMXSB+1'),src=sgpr('AddressMXSB+1')))
    scale_preload_v=writer.vgprPool.checkOut(2,tag='scale_preload_mt128_panel_address')
    with writer.allocTmpSgpr(2,tag='scale_preload_mt128_panel_wave') as scale_preload_s:
        if not mxopt.common.common_mt128_panel_wave(writer, scale_preload_module, scale_preload_s.idx):
            scale_preload_module.add(VLShiftRightB32(dst=vgpr(scale_preload_v+1),shiftHex=6,src=vgpr('Serial')))
            scale_preload_module.add(SNop(1))
            scale_preload_module.add(VReadfirstlaneB32(dst=sgpr(scale_preload_s.idx),src=vgpr(scale_preload_v+1)))
        scale_preload_module.add(SMulI32(dst=sgpr(scale_preload_s.idx),src0=sgpr(scale_preload_s.idx),src1=1536))
        scale_preload_module.add(VAndB32(dst=vgpr(scale_preload_v),src0=63,src1=vgpr('Serial')))
        scale_preload_module.add(VLShiftLeftB32(dst=vgpr(scale_preload_v),shiftHex=2,src=vgpr(scale_preload_v)))
        scale_preload_module.add(SMovB32(dst=sgpr('SrdMXSB+2'),src=6144))
        for scale_preload_i in range(6):
            scale_preload_module.add(SAddU32(dst=mgpr(0),src0=sgpr(scale_preload_s.idx),src1=origin+scale_preload_i*256))
            scale_preload_module.add(SAddU32(dst=sgpr(scale_preload_s.idx+1),src0=sgpr(scale_preload_s.idx),src1=scale_preload_i*256))
            scale_preload_module.add(BufferLoadB32(dst=None,vaddr=vgpr(scale_preload_v),saddr=sgpr('SrdMXSB',4),soffset=sgpr(scale_preload_s.idx+1),mubuf=MUBUFModifiers(offen=True,lds=True)))
        scale_preload_module.add(VAddU32(dst=vgpr(read_address),src0=origin,src1=vgpr(scale_preload_v)))
    writer.vgprPool.checkIn(scale_preload_v)
    return scale_preload_module



def scale_preload_mt128_read(module, state):
    destination = list(state['emitter'].vgprTilesSB[0])[0]
    module.add(DSLoadB32(dst=vgpr(destination),src=vgpr(state['sb_panel_address']),
        ds=DSModifiers(offset=state['current_tile']*256)))


def scale_preload_mt128_m0_has_scalar_gap(kernel, next_instruction):
    # The SB-panel soffset add supplies the required cycle after its M0 add.
    return (mxopt.enabled(kernel, 'scale-preload')
        and mxopt.common.common_has_m25600_n32_output(kernel)
        and isinstance(next_instruction, SAddU32)
        and next_instruction.dst.regType == 's')



def scale_preload_n512_panels(writer, module, state):
    """Copy the two complete 5120-byte swizzle groups once per workgroup."""
    temporary = writer.vgprPool.checkOut(1, tag='n512 scale panel copy')
    module.add(VLShiftLeftB32(dst=vgpr(temporary),shiftHex=4,src=vgpr('Serial')))
    with writer.allocTmpSgpr(6,alignment=4,tag='n512 scale panel SRD') as lease:
        srd,offset,limit = lease.idx,lease.idx+4,lease.idx+5
        for tensor,origin in (('MXSA',135168),('MXSB',147456)):
            module.add(SMovB32(dst=sgpr(srd),src=sgpr('Srd'+tensor)))
            module.add(SMovB32(dst=sgpr(srd+1),src=sgpr('Srd'+tensor+'+1')))
            module.add(SMovB32(dst=sgpr(limit),src=10240))
            if tensor == 'MXSB':
                module.add(SCmpEQU32(src0=sgpr('WorkGroup1'),src1=10))
                module.add(SCSelectB32(dst=sgpr(limit),src0=5120,src1=sgpr(limit)))
            compact = tensor=='MXSA' and mxopt.enabled(writer.states.kernel,'AIHPBLAS-5999-compact-scales')
            if compact:
                module.add(SMovB32(dst=sgpr(limit),src=320))
                module.add(SMulI32(dst=sgpr(offset),src0=sgpr('WorkGroup0'),src1=320))
                module.add(SAddU32(dst=sgpr(srd),src0=sgpr('AddressMXSA'),src1=sgpr(offset)))
                module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr('AddressMXSA+1'),src1=0))
            module.add(SMovB32(dst=sgpr(srd+2),src=sgpr(limit)))
            module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
            module.add(VReadfirstlaneB32(dst=sgpr(limit),src=vgpr('Serial')))
            module.add(SLShiftLeftB32(dst=sgpr(limit),shiftHex=4,src=sgpr(limit)))
            for part in range(1 if compact else 3):
                module.add(SAddU32(dst=mgpr(0),src0=sgpr(limit),src1=origin+part*4096))
                module.add(SMovB32(dst=sgpr(offset),src=part*4096))
                module.add(BufferLoadB128(dst=None,vaddr=vgpr(temporary),saddr=sgpr(srd,4),soffset=sgpr(offset),mubuf=MUBUFModifiers(offen=True,lds=True)))
    # The first activation publication also retires these older panel loads.
    writer.vgprPool.checkIn(temporary)


def scale_preload_n512_address(writer, module, state, tensor, source, destination, tile):
    origin = 135168 if tensor == 'SA' else 147456
    native = 28672 if tensor == 'SA' else 32768
    fixed = tensor=='SB' and mxopt.variant(writer.states.kernel,'scale-preload')=='n512'
    if not fixed or tile==0:
        module.add(VAddU32(dst=vgpr(destination),src0=origin-native+(0 if fixed else tile*256),src1=vgpr(source)))
    if fixed:state['sb_fixed_panel']=True
    if tensor == 'SA':
        scratch = state['weight_address'][1]
        module.add(VLShiftRightB32(dst=vgpr(scratch),shiftHex=7,src=vgpr('Serial')))
        module.add(VMulU32U24(dst=vgpr(scratch),src0=4864,src1=vgpr(scratch)))
        module.add(VAddU32(dst=vgpr(destination),src0=vgpr(scratch),src1=vgpr(destination)))
