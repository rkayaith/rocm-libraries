# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Place exact MT64 by 48 tiles in four weight by two token XCD rectangles."""
from rocisa.code import Label
from rocisa.container import sgpr
from rocisa.instruction import (SAndB32, SLShiftRightB32, SMovB32, SCmpEQU32,
    SCSelectB32, SBfeU32, SCmpGeU32, SCBranchSCC0, SEndpgm, SMulHIU32,
    SMulI32, SSubU32, SAddU32)
from tensilelite.Components.Subtile import mxopt


def xcd_grouping_n512_gate(kernel):
    return (mxopt.variant(kernel, 'xcd-grouping') == 'n512'
        and mxopt.lds_ring.lds_ring_n512_gate(kernel)
        and mxopt.enabled(kernel, 'early-weight-loads')
        and mxopt.enabled(kernel, 'specialized-prologue'))


def xcd_grouping_n512_workgroups(writer, module, raw, row, token):
    """Grid240 interleaves XCDs; unused positions terminate before input loads."""
    if 'MxoptN512XcdTiles' in writer.sgprs:
        module.add(SMovB32(dst=sgpr(row),src=sgpr('MxoptN512XcdTiles')))
        module.add(SMovB32(dst=sgpr(token),src=sgpr('MxoptN512XcdTiles+1')))
        return
    module.add(writer.defineSgpr('MxoptN512XcdTiles',2))
    with writer.allocTmpSgpr(6,tag='n512 XCD rectangle') as lease:
        xcd,j,table,count,quotient,remainder = range(lease.idx,lease.idx+6)
        module.add(SAndB32(dst=sgpr(xcd),src0=sgpr(raw),src1=7))
        module.add(SLShiftRightB32(dst=sgpr(j),src=sgpr(raw),shiftHex=3))
        module.add(SMovB32(dst=sgpr(table),src='0x78a0000'))
        for index,value in enumerate(('0x78a0500','0x6080a00','0x6080e00','0x64ac000','0x64ac500','0x508ca00','0x508ce00'),1):
            module.add(SCmpEQU32(src0=sgpr(xcd),src1=index))
            module.add(SCSelectB32(dst=sgpr(table),src0=value,src1=sgpr(table)))
        module.add(SBfeU32(dst=sgpr(count),src0=sgpr(table),src1='0x60016'))
        valid = Label(writer.labels.getNameInc('MxoptN512XcdValid'),'')
        module.add(SCmpGeU32(src0=sgpr(j),src1=sgpr(count)))
        module.add(SCBranchSCC0(labelName=valid.getLabelName()))
        module.add(SEndpgm())
        module.add(valid)
        module.add(SAndB32(dst=sgpr(xcd),src0=sgpr(xcd),src1=2))
        module.add(SCmpEQU32(src0=sgpr(xcd),src1=0))
        module.add(SCSelectB32(dst=sgpr(count),src0='0xcccccccd',src1=0))
        module.add(SMulHIU32(dst=sgpr(quotient),src0=sgpr(j),src1=sgpr(count)))
        module.add(SLShiftRightB32(dst=sgpr(quotient),src=sgpr(quotient),shiftHex=2))
        module.add(SLShiftRightB32(dst=sgpr(remainder),src=sgpr(j),shiftHex=2))
        module.add(SCmpEQU32(src0=sgpr(xcd),src1=0))
        module.add(SCSelectB32(dst=sgpr(quotient),src0=sgpr(quotient),src1=sgpr(remainder)))
        module.add(SBfeU32(dst=sgpr(count),src0=sgpr(table),src1='0x50011'))
        module.add(SMulI32(dst=sgpr(remainder),src0=sgpr(quotient),src1=sgpr(count)))
        module.add(SSubU32(dst=sgpr(remainder),src0=sgpr(j),src1=sgpr(remainder)))
        module.add(SBfeU32(dst=sgpr(count),src0=sgpr(table),src1='0x50008'))
        module.add(SAddU32(dst=sgpr(row),src0=sgpr(count),src1=sgpr(remainder)))
        module.add(SBfeU32(dst=sgpr(count),src0=sgpr(table),src1='0x4000d'))
        module.add(SAddU32(dst=sgpr(token),src0=sgpr(count),src1=sgpr(quotient)))
    module.add(SMovB32(dst=sgpr('MxoptN512XcdTiles'),src=sgpr(row)))
    module.add(SMovB32(dst=sgpr('MxoptN512XcdTiles+1'),src=sgpr(token)))
