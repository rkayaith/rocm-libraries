# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native AIHPBLAS-5998-preshuffle emission hooks."""
from tensilelite.Components.Subtile import mxopt

def aihpblas_5998_preshuffle_assignderivedparameters_2857(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"AIHPBLAS-5998-preshuffle requires native one-wave activation-lookahead and COL16_4R16 host weights")
    return True

def aihpblas_5998_preshuffle_emitgeneratedprologue_198(mt0):
    records=mt0*1280
    return records

def aihpblas_5998_preshuffle_mapn128_13(SAndB32, SLShiftLeftB32, SLShiftRightB32, module, raw, row, token):
    from rocisa.instruction import SAddU32
    from rocisa.container import sgpr
    module.add(SAndB32(dst=sgpr(row),src0=sgpr(raw),src1=7))
    module.add(SLShiftLeftB32(dst=sgpr(row),src=sgpr(row),shiftHex=5))
    module.add(SLShiftRightB32(dst=sgpr(token),src=sgpr(raw),shiftHex=3))
    module.add(SAddU32(dst=sgpr(row),src0=sgpr(row),src1=sgpr(token)))
    module.add(SAndB32(dst=sgpr(token),src0=sgpr(row),src1=1))
    module.add(SLShiftRightB32(dst=sgpr(row),src=sgpr(row),shiftHex=1))

def aihpblas_5998_preshuffle_emitsinglebufferload_1712(offsetK):
    offsetK *= 16
    return offsetK

def aihpblas_5998_preshuffle_grcomputeoffset_legacy_706(colBytes, colId, module, rowId, tmpVgpr, writer):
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

