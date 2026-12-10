# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native AIHPBLAS-5998-preshuffle emission hooks."""
from rocisa.instruction import SAndB32
from rocisa.instruction import SLShiftLeftB32
from rocisa.instruction import SLShiftRightB32

from tensilelite.Components.Subtile import mxopt


def aihpblas_5998_preshuffle_reject_incompatible_weight_layout(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"AIHPBLAS-5998-preshuffle requires native one-wave activation-lookahead and COL16_4R16 host weights")
    return True

def aihpblas_5998_preshuffle_weight_panel_records(mt0):
    records=mt0*1280
    return records

def aihpblas_5998_preshuffle_map_n128_weight_rows(module, raw, row, token):
    from rocisa.instruction import SAddU32
    from rocisa.container import sgpr
    module.add(SAndB32(dst=sgpr(row),src0=sgpr(raw),src1=7))
    module.add(SLShiftLeftB32(dst=sgpr(row),src=sgpr(row),shiftHex=5))
    module.add(SLShiftRightB32(dst=sgpr(token),src=sgpr(raw),shiftHex=3))
    module.add(SAddU32(dst=sgpr(row),src0=sgpr(row),src1=sgpr(token)))
    module.add(SAndB32(dst=sgpr(token),src0=sgpr(row),src1=1))
    module.add(SLShiftRightB32(dst=sgpr(row),src=sgpr(row),shiftHex=1))

def aihpblas_5998_preshuffle_weight_half_offset(offsetK):
    offsetK *= 16
    return offsetK

def aihpblas_5998_preshuffle_build_weight_byte_offset(colBytes, colId, module, rowId, tmpVgpr, writer):
    from tensilelite.Components.Subtile.SubtileGREmit import VAddU32, VLShiftLeftB32, VLShiftRightB32, vgpr
    if writer.states.kernel.get('MxDescriptorM',4096)==8192 or writer.states.kernel.get('MxDescriptorN',32)==128:
      extra=writer.vgprPool.checkOut(1,tag='mxfp8ShuffledWave')
      from rocisa.instruction import VAndB32,VMulU32U24
      module.add(VAndB32(dst=vgpr(tmpVgpr),src0=15,src1=vgpr(rowId)))
      module.add(VLShiftLeftB32(dst=vgpr(tmpVgpr),shiftHex=4,src=vgpr(tmpVgpr)))
      module.add(VLShiftRightB32(dst=vgpr(extra),shiftHex=4,src=vgpr(rowId)))
      module.add(VMulU32U24(dst=vgpr(extra),src0=20480,src1=vgpr(extra)))
      module.add(VAddU32(dst=vgpr(tmpVgpr),src0=vgpr(tmpVgpr),src1=vgpr(extra)))
      writer.vgprPool.checkIn(extra)
    else:
      module.add(VLShiftLeftB32(dst=vgpr(tmpVgpr),shiftHex=4,src=vgpr(rowId),comment="COL16_4R16 row"))
    module.add(VLShiftLeftB32(dst=vgpr(colBytes),shiftHex=8,src=vgpr(colId),comment="COL16_4R16 K fragment"))



def aihpblas_5998_preshuffle_validate_dependencies(printRejectionReason, state):
    """Select the reject incompatible weight layout path."""
    return (mxopt.enabled(
        state,
        'AIHPBLAS-5998-preshuffle',
    ) and (not (not state['ProblemType'].get('SwizzleTensorA', False) and (mxopt.enabled(
            state,
            'activation-lookahead',
        ) and state['MIWaveGroup'] == [1, 1] or ((state.get('MxDescriptorM', 4096) == 8192 or state.get('MxDescriptorN', 32) == 128) and state['MIWaveGroup'] == [2, 1] and mxopt.enabled(
            state,
            'scale-preload',
        )))))) and mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_reject_incompatible_weight_layout(
            printRejectionReason,
            state,
        )


def aihpblas_5998_preshuffle_can_build_weight_byte_offset(tc):
    """Select the build weight byte offset path."""
    return tc == 'A'


def aihpblas_5998_preshuffle_can_weight_half_offset(tileInfo):
    """Select the weight half offset path."""
    return tileInfo.tc == 'A'
