# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native AIHPBLAS-5999-compact-scales emission hooks."""

from typing import Mapping
from tensilelite.Components.Subtile import mxopt
from tensilelite.Common.MxScaleLayout import mxFreeTile


def aihpblas_5999_compact_scales_set_panel_buffer_limit(module, stmp, strideF, tc):
    from tensilelite.KernelWriterAssembly import SAddU32, sgpr
    module.add(SAddU32(dst=sgpr("Srd%s+2"%tc),src0=sgpr(stmp+0),src1=strideF,
                       comment="compact full-panel buffer_load limit"))

def aihpblas_5999_compact_scales_reject_missing_preload_chain(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"AIHPBLAS-5999-compact-scales requires the native kernarg-preload chain")
    return True


def aihpblas_5999_compact_scales_require_scale_stride(fields):
    fields.append(('StridesMXSA',40))

def aihpblas_5999_compact_scales_convert_panel_lane_offset(m, v):
    from rocisa.instruction import VLShiftRightB32
    from rocisa.container import vgpr
    m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=4,src=vgpr(v)))

def aihpblas_5999_compact_scales_set_panel_stride_and_origin(m, reg):
    from rocisa.instruction import SMovB32, VAndB32
    from rocisa.container import sgpr, vgpr
    m.add(SMovB32(dst=sgpr('StridesMXSA'),src=40))
    m.add(VAndB32(dst=vgpr(reg),src0=0,src1=vgpr('Serial')))

def aihpblas_5999_compact_scales_place_n128_scale_panel(kernel, layout, writer):
    panel=5*int(layout.totalSize)
    writer._mxfp8ExactLdsOffsets={"A":layout.offsets["A"],"B":layout.offsets["B"],"MXSA":panel,"MXSB":layout.offsets["MXSB"]}
    kernel["LdsNumBytes"]=max(kernel["LdsNumBytes"],panel+2048)

def aihpblas_5999_compact_scales_place_m8192_scale_panels(kernel, layout, writer):
    panelBase=5*int(layout.totalSize)
    writer._mxfp8ExactLdsOffsets={"A":layout.offsets["A"],"B":layout.offsets["B"],"MXSA":panelBase,"MXSB":panelBase+2048 if mxopt.enabled(
            kernel,
            'scale-preload',
        ) else layout.offsets["MXSB"]}
    kernel["LdsNumBytes"]=max(kernel["LdsNumBytes"],panelBase+(6144 if mxopt.enabled(
        kernel,
        'scale-preload',
    ) else 2048))
    if mxopt.enabled(kernel, 'scale-preload'):
        mxopt.scale_preload.scale_preload_place_m8192_stage_layout(kernel, layout, writer)

def aihpblas_5999_compact_scales_select_scale_bytes(module, r, self, ti):
    from tensilelite.Components.Subtile.InstructionEmitter import VAndB32, VLShiftLeftB32, VLShiftRightB32, vgpr
    shift = ti.scalePermSelVgpr
    if mxopt.enabled(
        self.kernel,
        'aligned-scale-reads',
    ) and mxopt.aligned_scale_reads.aligned_scale_reads_scale_byte_shift_applies(
        self,
    ): shift = mxopt.aligned_scale_reads.aligned_scale_reads_scale_byte_shift(
            self,
        )
    else:
        module.add(VAndB32(dst=vgpr(shift),src0=3,src1=vgpr(ti.sharedVgprLROffset[0])))
        module.add(VLShiftLeftB32(dst=vgpr(shift),shiftHex=3,src=vgpr(shift)))
    for half in range(2):
        module.add(VLShiftRightB32(dst=vgpr(r+half),shiftHex=vgpr(shift),src=vgpr(r+half),
                                  comment='compact scale lane-byte selector'))

def aihpblas_5999_compact_scales_load_scale_half_pair(module, ti, vdst):
    from tensilelite.Components.Subtile.InstructionEmitter import DSLoadB32, DSModifiers, VAndB32, vgpr
    address = ti.scalePermSelVgpr
    module.add(VAndB32(dst=vgpr(address),src0="0xfffffffc",
                      src1=vgpr(ti.sharedVgprLROffset[0])))
    for kStep in range(2):
        module.add(DSLoadB32(dst=vgpr(vdst+kStep),src=vgpr(address),
            ds=DSModifiers(offset=4*kStep),comment='aligned compact K-half scale group'))



# PROTOTYPE (compress worker): gfx950 subtile MXFP8 with compact 32x32 weight
# scales, following FlyDSL bmm_a8w8_mxscale_gfx950: the scale tensor is the plain
# row-major Sw[ceil(M/32), roundUp(ceil(K/32), 8)]; each 32-row group's K-step
# bytes are staged in LDS and every lane picks its byte by K group.
MX_COMPACT_FREE = 32


def aihpblas_5999_compact_scales_is_compact_subtile(kernel: Mapping, tc: str) -> bool:
    """True when tc is an MX scale read in the compact 32x32 subtile layout."""
    if tc not in ("MXSA", "MXSB") or not kernel.get("UseSubtileImpl"):
        return False
    return mxFreeTile(kernel, tc) == MX_COMPACT_FREE



def aihpblas_5999_compact_scales_mfma_scale_register(scaleAVgpr, scalePhase, kShapeA):
    kStep = scalePhase % kShapeA
    scaleAVgpr = scaleAVgpr + kStep
    sAsel = 0
    return scaleAVgpr, sAsel

def aihpblas_5999_compact_scales_load_subtile_scale(self, module, ti, vdst, dsOffset, placement):
    from rocisa.container import vgpr
    from rocisa.instruction import DSLoadU8
    from rocisa.container import DSModifiers
    assert dsOffset == 0, "compact scale prototype supports one scale group per wave"
    if mxopt.enabled(
        self.kernel,
        'aligned-scale-reads',
    ) and mxopt.aligned_scale_reads.aligned_scale_reads_load_aligned_scale_pair_applies(
        self,
    ): mxopt.aligned_scale_reads.aligned_scale_reads_load_aligned_scale_pair(
            module,
            placement,
            self,
            vdst,
        )
    elif mxopt.enabled(
        self.kernel,
        'AIHPBLAS-5999-compact-scales',
    ): mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_load_scale_half_pair(
            module,
            ti,
            vdst,
        )
    else:
        for kStep in range(2):
            module.add(DSLoadU8(dst=vgpr(vdst+kStep),src=vgpr(ti.sharedVgprLROffset[0]),
                ds=DSModifiers(offset=4*kStep),comment='compact K-half scale byte'))

def aihpblas_5999_compact_scales_build_group_offsets(module, kernel, writer, ti_, tc):
    from rocisa.container import sgpr, vgpr
    from rocisa.instruction import VAndB32, SMovB32, VMulLOU32
    # PROTOTYPE (compress): one 16-byte load per 32-row group; thread t loads
    # group t % numGroups at the group's current K step. Lane t of each wave
    # lands at LDS M0 + 16*t, so wave 0's first numGroups lanes stage every
    # group at COMPACT_LDS_GROUP_STRIDE.
    numGroups = kernel["MacroTile0"] // 32
    assert numGroups & (numGroups - 1) == 0
    stmp = writer.sgprPool.checkOut(1, tag="_graCompact_stmp")
    module.add(VAndB32(dst=vgpr(ti_.sharedVgprGROffset[0]), src0=hex(numGroups - 1), src1=vgpr("Serial"),
               comment="%s compact: group = serial %% %u" % (tc, numGroups)))
    module.add(SMovB32(dst=sgpr(stmp), src=sgpr("ScaleGroupSpan%s"%tc), comment="compact group row bytes"))
    module.add(VMulLOU32(dst=vgpr(ti_.sharedVgprGROffset[0]), src0=sgpr(stmp), src1=vgpr(ti_.sharedVgprGROffset[0]),
               comment="%s compact: group * row bytes" % tc))
    writer.sgprPool.checkIn(stmp)
    return module

def aihpblas_5999_compact_scales_add_lane_offset(module, writer, tiA_, laneOffset):
    from rocisa.container import vgpr
    from rocisa.instruction import VLShiftRightB32, VAddU32
    compactLane = writer.vgprPool.checkOut(1, tag="_lraCompact_lane")
    module.add(VLShiftRightB32(dst=vgpr(compactLane), shiftHex=hex(4), src=vgpr(laneOffset), comment="scaleA compact: k_lo = laneId / 16"))
    module.add(VAddU32(dst=vgpr(tiA_.sharedVgprLROffset[0]), src0=vgpr(compactLane), src1=vgpr(tiA_.sharedVgprLROffset[0]), comment="scaleA compact: lrOffset += k_lo"))
    writer.vgprPool.checkIn(compactLane)



def aihpblas_5999_compact_scales_can_set_panel_buffer_limit(isMxSwizzledScaleLayout, tc):
    """Select the set panel buffer limit path."""
    return isMxSwizzledScaleLayout and tc == 'MXSA'


def aihpblas_5999_compact_scales_supports_scale_architecture(tc, mxBlock, state):
    """Select the validatemx block128 arch path."""
    return tc == 'A' and mxBlock == 32 and (state['ProblemType']['MXBlockFreeA'] == 32) and state.get('UseSubtileImpl') and (state['ISA'][:2] == (9, 5)) and (state['MacroTile0'] // state['MIWaveGroup'][0] == 32 or mxopt.enabled(
            state,
            'AIHPBLAS-5999-compact-scales',
        ))


def aihpblas_5999_compact_scales_validate_dependencies(printRejectionReason, state):
    """Select the reject missing preload chain path."""
    return (mxopt.enabled(
        state,
        'AIHPBLAS-5999-compact-scales',
    ) and (not mxopt.enabled(
        state,
        'kernarg-preload-loads',
    ))) and mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_reject_missing_preload_chain(
            printRejectionReason,
            state,
        )


def aihpblas_5999_compact_scales_can_select_scale_bytes(tensor):
    """Select the select scale bytes path."""
    return tensor == 'SA'


def aihpblas_5999_compact_scales_place_m8192_scale_panels_applies(kernel):
    """Select place m8192 scale panels for this schedule."""
    return kernel.get('MxDescriptorM', 4096) == 8192
