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

from rocisa.instruction import SOrB32, SCBranchSCC1, SMulI32, VMulPKF32, VAddPKF32
from rocisa.container import VOP3PModifiers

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


def custom_store_epilogue_n512_gate(kernel):
    return (mxopt.variant(kernel, 'custom-store-epilogue') == 'n512'
        and mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_n512_gate(kernel)
        and not kernel.get('MIArchVgpr', False)
        and kernel['ProblemType']['DestDataType'].isBFloat16())


def custom_store_epilogue_n512_emit(writer, kernel, module):
    generic = Label(writer.labels.getNameInc('MxoptLeanGeneric'), '')
    temporary = writer.vgprPool.checkOutAligned(24, 4, tag='mxopt lean output', preventOverflow=False)
    values, packed, address, lane, wave, row = temporary, temporary+12, temporary+18, temporary+19, temporary+20, temporary+21
    with writer.allocTmpSgpr(16, alignment=4, tag='mxopt lean guard and SRD') as lease:
        srd, scratch, args, activation = lease.idx, lease.idx+4, lease.idx+8, lease.idx+5
        module.add(SAndB32(dst=sgpr(scratch),src0=sgpr('ArgType'),src1=255))
        module.add(SCmpEQU32(src0=sgpr(scratch),src1=2))
        module.add(SCBranchSCC1(labelName=generic.getLabelName()))
        module.add(SAndB32(dst=sgpr(scratch),src0=sgpr('GSU'),src1=4095))
        for register, expected in ((scratch,1),('SizeI',1152),('SizeJ',512),('Beta',0),('WorkGroup2',0)):
            module.add(SCmpEQU32(src0=sgpr(register),src1=expected))
            module.add(SCBranchSCC0(labelName=generic.getLabelName()))
        for offset in (0,4):
            module.add(SLoadB128(dst=sgpr(args+offset,4),base=sgpr('KernArgAddress',2),soffset=120+offset*4))
        module.add(SLoadB32(dst=sgpr(activation),base=sgpr('KernArgAddress',2),soffset=168))
        module.add(SWaitCnt(kmcnt=0))
        for index in range(8):
            module.add(SOrB32(dst=sgpr(activation),src0=sgpr(activation),src1=sgpr(args+index)))
        module.add(SCmpEQU32(src0=sgpr(activation),src1=0))
        module.add(SCBranchSCC0(labelName=generic.getLabelName()))
        if mxopt.enabled(kernel, 'direct-epilogue-entry'):
            mxopt.direct_epilogue_entry.direct_epilogue_entry_n512_publish_accumulators(writer, module)
        for index in range(12):
            module.add(VAccvgprReadB32(dst=vgpr(values+index),src=accvgpr(index)))
        if not (mxopt.enabled(kernel,'epilogue-trim') and mxopt.epilogue_trim.epilogue_trim_n512_lane_address_is_dead(kernel)):
            module.add(VAndB32(dst=vgpr(lane),src0=63,src1=vgpr('Serial')))
            module.add(VLShiftRightB32(dst=vgpr(wave),shiftHex=6,src=vgpr('Serial')))
            module.add(VLShiftLeftB32(dst=vgpr(wave),shiftHex=4,src=vgpr(wave)))
            module.add(VLShiftRightB32(dst=vgpr(row),shiftHex=4,src=vgpr(lane)))
            module.add(VLShiftLeftB32(dst=vgpr(row),shiftHex=2,src=vgpr(row)))
            module.add(VAddU32(dst=vgpr(row),src0=vgpr(wave),src1=vgpr(row)))
            module.add(SLShiftLeftB32(dst=sgpr(scratch),shiftHex=6,src=sgpr('WorkGroup0')))
            module.add(VAddU32(dst=vgpr(row),src0=sgpr(scratch),src1=vgpr(row)))
            module.add(VAndB32(dst=vgpr(lane),src0=15,src1=vgpr(lane)))
            module.add(SMulI32(dst=sgpr(scratch),src0=sgpr('WorkGroup1'),src1=48))
            module.add(VAddU32(dst=vgpr(lane),src0=sgpr(scratch),src1=vgpr(lane)))
            module.add(VMulLOU32(dst=vgpr(address),src0=vgpr(lane),src1=sgpr('StrideD1J')))
            module.add(VAddU32(dst=vgpr(address),src0=vgpr(row),src1=vgpr(address)))
            module.add(VLShiftLeftB32(dst=vgpr(address),shiftHex=1,src=vgpr(address)))
        module.add(SMovB64(dst=sgpr(srd,2),src=sgpr('AddressD',2)))
        module.add(SMulI32(dst=sgpr(srd+2),src0=sgpr('SizeJ'),src1=sgpr('StrideD1J')))
        module.add(SLShiftLeftB32(dst=sgpr(srd+2),shiftHex=1,src=sgpr(srd+2)))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
        module.add(SLShiftLeftB32(dst=sgpr(scratch),shiftHex=5,src=sgpr('StrideD1J')))
        for index in range(0,12,2):
            module.add(VMulPKF32(dst=vgpr(values+index,2),src0=sgpr('Alpha',2),src1=vgpr(values+index,2),
                vop3=VOP3PModifiers(op_sel_hi=[0,1,1])))
            module.add(VAddPKF32(dst=vgpr(values+index,2),src0=vgpr(values+index,2),src1=0))
        for index in range(6):
            module.add(VCvtPkF32toBF16(dst=vgpr(packed+index),src0=vgpr(values+index*2),src1=vgpr(values+index*2+1)))
        if mxopt.variant(kernel, 'whole-line-output-store') == 'n512':
            mxopt.whole_line_output_store.whole_line_output_store_n512_emit(writer, kernel, module, packed, srd)
        else:
            for group in range(3):
                module.add(BufferStoreB64(src=vgpr(packed+group*2,2),vaddr=vgpr(address),saddr=sgpr(srd,4),soffset=0,mubuf=MUBUFModifiers(offen=True,nt=bool(kernel['NonTemporalD'] & 4))))
                if group < 2:module.add(VAddU32(dst=vgpr(address),src0=sgpr(scratch),src1=vgpr(address)))
        module.add(SEndpgm())
        module.add(generic)
    writer.vgprPool.checkIn(temporary)
