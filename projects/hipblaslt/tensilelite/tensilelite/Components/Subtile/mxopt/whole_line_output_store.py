# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Transpose native BF16 pair packs through a padded LDS output tile."""
from tensilelite.Components.Subtile import mxopt
from rocisa.code import Module, Label
from rocisa.container import vgpr,sgpr,accvgpr,DSModifiers,MUBUFModifiers
from rocisa.instruction import (VAndB32,VBfeU32,VLShiftRightB32,VLShiftLeftB32,
    VLShiftLeftAddU32,VMulU32U24,VMulLOU32,VAddU32,VCvtPkF32toBF16,
    DSStoreB64,DSLoadB128,SWaitCnt,SBarrier,BufferStoreB128,SNop,
    SMulI32,SAddU32,SAddCU32,SMovB32,VAccvgprReadB32,SEndpgm,SCmpEQU32,SCBranchSCC0)


def whole_line_output_store_mt128_gate(batch):
    kernel = batch.kernel
    return (kernel.get('MxDescriptorM') == 25600 and kernel.get('MxDescriptorN') == 32
        and kernel['MacroTile0'] == 128 and kernel['MacroTile1'] == 32
        and kernel['NumThreads'] == 256 and kernel['ProblemType']['DestDataType'].isBFloat16()
        and (batch._fusedFullTileNoGuards() or (not batch.edge and not batch.beta)))


def whole_line_output_store_mt128_pack(batch, sum0, sum1, prefix, block_n, pack_override):
    writer = batch.parentWriter
    module = Module('16bitSubtilePairedStorePhase1')
    packed = batch.cvtVgprStruct.vgprBf16Temp if pack_override is None else pack_override
    batch._mxoptWholeLineN = block_n
    address = writer.vgprPool.checkOut(3,tag='mxopt output tile write address')
    for group, source in enumerate((sum0,sum1)):
        for half in (0,1):
            module.add(VCvtPkF32toBF16(dst=batch._vPackReg(packed,group*2+half),
                src0=vgpr('ValuC+'+str(source+half*2-prefix)),
                src1=vgpr('ValuC+'+str(source+half*2+1-prefix))))
    module.add(VAndB32(dst=vgpr(address),src0=15,src1=vgpr('Serial')))
    module.add(VMulU32U24(dst=vgpr(address),src0=272,src1=vgpr(address)))
    module.add(VLShiftRightB32(dst=vgpr(address+1),shiftHex=6,src=vgpr('Serial')))
    module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(address+1),shiftHex=6,src1=vgpr(address)))
    module.add(VBfeU32(dst=vgpr(address+2),src0=vgpr('Serial'),src1=4,src2=2))
    module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(address+2),shiftHex=3,src1=vgpr(address)))
    module.add(VAddU32(dst=vgpr(address),src0=73728,src1=vgpr(address)))
    module.add(SNop(0))
    for group in (0,1):
        module.add(DSStoreB64(dstAddr=vgpr(address),src=batch._vPackReg(packed,group*2,2),
            ds=DSModifiers(offset=block_n*4352+group*32)))
    module.add(SWaitCnt(dscnt=0,comment='whole-line-output-store: pack scratch retired'))
    writer.vgprPool.checkIn(address)
    return module


def whole_line_output_store_mt128_commit(batch):
    module = Module('16bitSubtilePairedStorePhase2')
    if batch._mxoptWholeLineN == 0:
        return module
    writer=batch.parentWriter
    temporary=writer.vgprPool.checkOutAligned(12,4,tag='mxopt output tile read address',preventOverflow=False)
    values,row,chunk,address=temporary,temporary+8,temporary+9,temporary+10
    module.add(SWaitCnt(dscnt=0))
    module.add(SBarrier(comment='whole-line-output-store: complete output tile'))
    module.add(VLShiftRightB32(dst=vgpr(row),shiftHex=4,src=vgpr('Serial')))
    module.add(VAndB32(dst=vgpr(chunk),src0=15,src1=vgpr('Serial')))
    module.add(VMulU32U24(dst=vgpr(address),src0=272,src1=vgpr(row)))
    module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(chunk),shiftHex=4,src1=vgpr(address)))
    module.add(VAddU32(dst=vgpr(address),src0=73728,src1=vgpr(address)))
    for half in (0,1):
        module.add(DSLoadB128(dst=vgpr(values+half*4,4),src=vgpr(address),ds=DSModifiers(offset=half*4352)))
    module.add(VMulLOU32(dst=vgpr(address),src0=vgpr(row),src1=sgpr('StrideD1J')))
    module.add(VLShiftLeftB32(dst=vgpr(address),shiftHex=1,src=vgpr(address)))
    module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(chunk),shiftHex=4,src1=vgpr(address)))
    with writer.allocTmpSgpr(6,alignment=4,tag='mxopt whole-line output SRD') as lease:
        srd,offset,second=lease.idx,lease.idx+4,lease.idx+5
        module.add(SMulI32(dst=sgpr(offset),src0=sgpr('WorkGroup0'),src1=256))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr('AddressD'),src1=sgpr(offset)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr('AddressD+1'),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=32*25600*2))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
        module.add(SMovB32(dst=sgpr(second),src=16*25600*2))
        module.add(SWaitCnt(dscnt=0))
        for half in (0,1):
            module.add(BufferStoreB128(src=vgpr(values+half*4,4),vaddr=vgpr(address),saddr=sgpr(srd,4),
                soffset=0 if half==0 else sgpr(second),mubuf=MUBUFModifiers(offen=True,nt=bool(batch.kernel['NonTemporalD'] & 4))))
        module.add(SNop(0))
    writer.vgprPool.checkIn(temporary)
    return module


def whole_line_output_store_mt128_direct(writer, kernel, module, scheduler, state):
    """Use the proven exact entry to pack the complete native accumulator tile once."""
    if mxopt.variant(kernel, "specialized-prologue") != "mt128":
        return
    generic = Label(writer.labels.getNameInc('MxoptMt128GenericFinal'), '')
    module.add(SCmpEQU32(src0=sgpr('MxoptSpecializedEntry'),src1=1))
    module.add(SCBranchSCC0(labelName=generic.getLabelName()))
    for half in mxopt.preshuffle_to_registers.preshuffle_to_registers_mt128_mfmas(scheduler, state):
        for instruction in half:module.add(instruction)
    temporary=writer.vgprPool.checkOutAligned(32,4,tag='mxopt direct output tile',preventOverflow=False)
    values,packed,address,row,chunk=temporary,temporary+16,temporary+24,temporary+25,temporary+26
    module.add(VAndB32(dst=vgpr(address),src0=15,src1=vgpr('Serial')))
    module.add(VMulU32U24(dst=vgpr(address),src0=272,src1=vgpr(address)))
    module.add(VLShiftRightB32(dst=vgpr(row),shiftHex=6,src=vgpr('Serial')))
    module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(row),shiftHex=6,src1=vgpr(address)))
    module.add(VBfeU32(dst=vgpr(chunk),src0=vgpr('Serial'),src1=4,src2=2))
    module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(chunk),shiftHex=3,src1=vgpr(address)))
    module.add(VAddU32(dst=vgpr(address),src0=73728,src1=vgpr(address)))
    module.add(SNop(1,comment='whole-line-output-store: retire terminal MFMA accumulator writes'))
    for index in range(16):
        module.add(VAccvgprReadB32(dst=vgpr(values+index),src=accvgpr(index)))
    for index in range(8):
        module.add(VCvtPkF32toBF16(dst=vgpr(packed+index),src0=vgpr(values+index*2),src1=vgpr(values+index*2+1)))
    for block in range(2):
        for group in range(2):
            module.add(DSStoreB64(dstAddr=vgpr(address),src=vgpr(packed+block*4+group*2,2),ds=DSModifiers(offset=block*4352+group*32)))
    module.add(SWaitCnt(dscnt=0))
    module.add(SBarrier())
    module.add(VLShiftRightB32(dst=vgpr(row),shiftHex=4,src=vgpr('Serial')))
    module.add(VAndB32(dst=vgpr(chunk),src0=15,src1=vgpr('Serial')))
    module.add(VMulU32U24(dst=vgpr(address),src0=272,src1=vgpr(row)))
    module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(chunk),shiftHex=4,src1=vgpr(address)))
    module.add(VAddU32(dst=vgpr(address),src0=73728,src1=vgpr(address)))
    for half in (0,1):
        module.add(DSLoadB128(dst=vgpr(values+half*4,4),src=vgpr(address),ds=DSModifiers(offset=half*4352)))
    module.add(VMulLOU32(dst=vgpr(address),src0=vgpr(row),src1=sgpr('StrideD1J')))
    module.add(VLShiftLeftB32(dst=vgpr(address),shiftHex=1,src=vgpr(address)))
    module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(chunk),shiftHex=4,src1=vgpr(address)))
    with writer.allocTmpSgpr(6,alignment=4,tag='mxopt direct output SRD') as lease:
        srd,offset,second=lease.idx,lease.idx+4,lease.idx+5
        module.add(SMulI32(dst=sgpr(offset),src0=sgpr('WorkGroup0'),src1=256))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr('AddressD'),src1=sgpr(offset)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr('AddressD+1'),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=32*25600*2))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
        module.add(SMovB32(dst=sgpr(second),src=16*25600*2))
        module.add(SWaitCnt(dscnt=0))
        for half in (0,1):
            module.add(BufferStoreB128(src=vgpr(values+half*4,4),vaddr=vgpr(address),saddr=sgpr(srd,4),soffset=0 if half==0 else sgpr(second),mubuf=MUBUFModifiers(offen=True,nt=bool(kernel['NonTemporalD'] & 4))))
    module.add(SEndpgm())
    module.add(generic)
    writer.vgprPool.checkIn(temporary)
