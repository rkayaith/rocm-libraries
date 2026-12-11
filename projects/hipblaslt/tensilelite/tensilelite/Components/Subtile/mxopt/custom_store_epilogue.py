# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Guarded direct BF16 store for the one-wave MT16 MultipleBuffer owner."""
from rocisa.code import Module, Label
from tensilelite.Components.Subtile import mxopt
from rocisa.container import sgpr, vgpr, accvgpr, MUBUFModifiers
from rocisa.instruction import (SCmpEQU32, SCmpEQU64, SCBranchSCC0, SAndB32,
    SLoadB128, SLoadB32, SLShiftLeftB32, VAndB32, VAddU32, VMulLOU32,
    VLShiftRightB32, VLShiftLeftB32, VAddLShiftLeftU32, VAccvgprReadB32,
    SWaitCnt, SMovB64, SMovB32, VCvtPkF32toBF16, SNop, BufferStoreB64, SEndpgm)


def custom_store_epilogue_mt16_gate(kernel):
    return mxopt.variant(kernel, 'custom-store-epilogue') == 'mt16' and mxopt.common.common_mt16_config(kernel)


def custom_store_epilogue_mt16_store(writer, kernel):
    module = Module('custom-store-epilogue MT16 direct store')
    # Preserve the historical assembly label so the renamed hack emits identical bytes.
    fallback = Label(writer.labels.getNameInc('MxoptLeanGeneric'), '')
    # This join follows the native operand drain. The generic store remains intact.
    for register, value in [('ArgType',0), ('GSU',1), ('Alpha',0x3f800000),
            ('Beta',0)]:
        module.add(SCmpEQU32(src0=sgpr(register), src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    module.add(SAndB32(dst=sgpr(48),src0=sgpr('SizeI'),src1=15))
    module.add(SCmpEQU32(src0=sgpr(48),src1=0))
    module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    for register, value in [('SizeJ',32), ('SizeK',1)]:
        module.add(SCmpEQU32(src0=sgpr(register), src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    # All four optional slots are contiguous in this exact native ABI.
    module.add(SLoadB128(dst=sgpr(48,4),base=sgpr('KernArgAddress',2),soffset=136))
    module.add(SLoadB32(dst=sgpr(56),base=sgpr('KernArgAddress',2),soffset=168))
    module.add(VAndB32(dst=vgpr(4),src0=15,src1=vgpr('Serial')))
    module.add(SLShiftLeftB32(dst=sgpr(57),src=sgpr('WorkGroup1'),shiftHex=4))
    module.add(VAddU32(dst=vgpr(4),src0=sgpr(57),src1=vgpr(4)))
    module.add(VMulLOU32(dst=vgpr(4),src0=sgpr('StrideD1J'),src1=vgpr(4)))
    module.add(VLShiftRightB32(dst=vgpr(5),src=vgpr('Serial'),shiftHex=4))
    module.add(VLShiftLeftB32(dst=vgpr(5),src=vgpr(5),shiftHex=2))
    module.add(SLShiftLeftB32(dst=sgpr(57),src=sgpr('WorkGroup0'),shiftHex=4))
    module.add(VAddU32(dst=vgpr(5),src0=sgpr(57),src1=vgpr(5)))
    module.add(VAddLShiftLeftU32(dst=vgpr(4),src0=vgpr(4),src1=vgpr(5),shiftHex=1))
    for index in range(4):
        module.add(VAccvgprReadB32(dst=vgpr(20+index),src=accvgpr(index)))
    module.add(SWaitCnt(kmcnt=0))
    for register in (48,50):
        module.add(SCmpEQU64(src0=sgpr(register,2),src1=0))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    module.add(SCmpEQU32(src0=sgpr(56),src1=0))
    module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    module.add(SMovB64(dst=sgpr(52,2),src=sgpr('AddressD',2)))
    module.add(SMovB32(dst=sgpr(54),src=0x7fffffff))
    module.add(SMovB32(dst=sgpr(55),src=0x20000))
    for index in range(2):
        module.add(VCvtPkF32toBF16(dst=vgpr(12+index),src0=vgpr(20+2*index),src1=vgpr(21+2*index)))
    module.add(SNop(0))
    module.add(BufferStoreB64(src=vgpr(12,2),vaddr=vgpr(4),saddr=sgpr(52,4),soffset=0,
        mubuf=MUBUFModifiers(offen=True,nt=kernel['NonTemporalD'] == 4)))
    module.add(SEndpgm())
    module.add(fallback)
    return module
