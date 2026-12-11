# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Guard the raw BF16 ABI once, then branch directly to the lean store."""
from rocisa.code import Label
from rocisa.container import sgpr
from rocisa.instruction import (SAndB32, SCmpEQU32, SCBranchSCC0, SCBranchSCC1,
    SLoadB128, SLoadB32, SWaitCnt, SOrB32, SNop)


def direct_epilogue_entry_n512_guard(writer, module, fallback):
    writer._mxoptN512DirectStore=Label(writer.labels.getNameInc('MxoptN512DirectStore'),'')
    with writer.allocTmpSgpr(10,alignment=4,tag='n512 direct store guard') as lease:
        args,activation,scratch=lease.idx,lease.idx+8,lease.idx+9
        module.add(SAndB32(dst=sgpr(scratch),src0=sgpr('ArgType'),src1=255))
        module.add(SCmpEQU32(src0=sgpr(scratch),src1=2))
        module.add(SCBranchSCC1(labelName=fallback.getLabelName()))
        module.add(SAndB32(dst=sgpr(scratch),src0=sgpr('GSU'),src1=4095))
        for register,value in ((scratch,1),('Beta',0),('WorkGroup2',0)):
            module.add(SCmpEQU32(src0=sgpr(register),src1=value))
            module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
        for offset in (0,4):
            module.add(SLoadB128(dst=sgpr(args+offset,4),base=sgpr('KernArgAddress',2),soffset=120+offset*4))
        module.add(SLoadB32(dst=sgpr(activation),base=sgpr('KernArgAddress',2),soffset=168))
        module.add(SWaitCnt(kmcnt=0))
        for index in range(8):
            module.add(SOrB32(dst=sgpr(activation),src0=sgpr(activation),src1=sgpr(args+index)))
        module.add(SCmpEQU32(src0=sgpr(activation),src1=0))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))


def direct_epilogue_entry_n512_publish_accumulators(writer, module):
    module.add(writer._mxoptN512DirectStore)
    module.add(SNop(7,comment="direct entry: MFMA accumulator read latency"))
