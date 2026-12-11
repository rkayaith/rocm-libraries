# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""early weight loads for the exact MT64 by 48 owner."""
from rocisa.code import Label
from tensilelite.Components.Subtile import mxopt
from rocisa.container import sgpr, vgpr, MUBUFModifiers
from rocisa.instruction import SCmpGeU32, SBranch, SMulHIU32, SSubU32, SCBranchSCC1, SMovB32, SWaitCnt, SCmpEQU32, SCBranchSCC0, SLShiftRightB32, SAndB32, SMulI32, SAddU32, SAddCU32, VAndB32, VLShiftRightB32, VMulU32U24, VLShiftLeftB32, VAddU32, BufferLoadB128

def early_weight_loads_n512_gate(kernel):
    return (mxopt.variant(kernel, 'early-weight-loads') == 'n512'
        and mxopt.lds_ring.lds_ring_n512_gate(kernel))


def early_weight_loads_n512_allocate(writer, module):
    writer._mxoptN512EarlyWeights = writer.vgprPool.checkOutAligned(64,4,tag='n512 entry weight banks',preventOverflow=False)
    module.add(writer.defineSgpr('MxoptN512Early',1))


def early_weight_loads_n512_issue(writer, kernel, module):
    """Two COL16_4R16 tiles ahead of generic coordinate and LDS setup."""
    reject = Label(writer.labels.getNameInc('MxoptN512EarlyReject'),'')
    module.add(SMovB32(dst=sgpr('MxoptN512Early'),src=0))
    module.add(SWaitCnt(kmcnt=0))
    for name,value in (('SizeI',1152),('SizeJ',512),('SizeL',5120),('StrideA0I',5120),('WGM',0x40000006 | kernel['WorkGroupMappingXCC'] << 16)):
        module.add(SCmpEQU32(src0=sgpr(name),src1=value))
        module.add(SCBranchSCC0(labelName=reject.getLabelName()))
    with writer.allocTmpSgpr(6,alignment=4,tag='n512 entry weight SRD') as lease:
        srd, offset, group = lease.idx,lease.idx+4,lease.idx+5
        early_weight_loads_n512_workgroups(writer,module,'WorkGroup0',group,srd+2,srd)
        module.add(SMulI32(dst=sgpr(offset),src0=sgpr(group),src1=64*5120))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr('AddressA'),src1=sgpr(offset)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr('AddressA+1'),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=64*5120))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
        address = writer.vgprPool.checkOut(2,tag='n512 entry lane address')
        module.add(VAndB32(dst=vgpr(address),src0=15,src1=vgpr('Serial')))
        module.add(VLShiftLeftB32(dst=vgpr(address),shiftHex=4,src=vgpr(address)))
        module.add(VAndB32(dst=vgpr(address+1),src0=63,src1=vgpr('Serial')))
        module.add(VLShiftRightB32(dst=vgpr(address+1),shiftHex=4,src=vgpr(address+1)))
        module.add(VLShiftLeftB32(dst=vgpr(address+1),shiftHex=8,src=vgpr(address+1)))
        module.add(VAddU32(dst=vgpr(address),src0=vgpr(address),src1=vgpr(address+1)))
        module.add(VLShiftRightB32(dst=vgpr(address+1),shiftHex=6,src=vgpr('Serial')))
        module.add(VMulU32U24(dst=vgpr(address+1),src0=16*5120,src1=vgpr(address+1)))
        module.add(VAddU32(dst=vgpr(address),src0=vgpr(address),src1=vgpr(address+1)))
        for tile in range(2):
            for chunk in range(4):
                module.add(BufferLoadB128(dst=vgpr(writer._mxoptN512EarlyWeights+tile*16+chunk*4,4),vaddr=vgpr(address),saddr=sgpr(srd,4),soffset=0,mubuf=MUBUFModifiers(offen=True,offset12=chunk*1024)))
            module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=4096))
            module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
        writer.vgprPool.checkIn(address)
    module.add(SMovB32(dst=sgpr('MxoptN512Early'),src=1))
    module.add(reject)


def early_weight_loads_n512_workgroups(writer, module, raw, row, token, scratch):
    """Runtime WGM6 maps the 18-by-11 grid in six-token then five-token strips."""
    if mxopt.enabled(writer.states.kernel, 'xcd-grouping') and mxopt.xcd_grouping.xcd_grouping_n512_gate(writer.states.kernel):
        mxopt.xcd_grouping.xcd_grouping_n512_workgroups(writer,module,raw,row,token)
        return
    tail = Label(writer.labels.getNameInc('MxoptN512MapTail'),'')
    done = Label(writer.labels.getNameInc('MxoptN512MapDone'),'')
    module.add(SMovB32(dst=sgpr(scratch),src=sgpr(raw)))
    if writer.states.kernel['WorkGroupMappingXCC'] == 8:
        remapped = Label(writer.labels.getNameInc('MxoptN512XccTail'),'')
        module.add(SCmpGeU32(src0=sgpr(scratch),src1=192))
        module.add(SCBranchSCC1(labelName=remapped.getLabelName()))
        module.add(SLShiftRightB32(dst=sgpr(token),src=sgpr(scratch),shiftHex=3))
        module.add(SAndB32(dst=sgpr(scratch+1),src0=sgpr(scratch),src1=7))
        module.add(SMulI32(dst=sgpr(scratch+1),src0=sgpr(scratch+1),src1=24))
        module.add(SAddU32(dst=sgpr(scratch),src0=sgpr(token),src1=sgpr(scratch+1)))
        module.add(remapped)
    module.add(SCmpGeU32(src0=sgpr(scratch),src1=108))
    module.add(SCBranchSCC1(labelName=tail.getLabelName()))
    module.add(SMulHIU32(dst=sgpr(row),src0=sgpr(scratch),src1="0xaaaaaaab"))
    module.add(SLShiftRightB32(dst=sgpr(row),src=sgpr(row),shiftHex=2))
    module.add(SMulI32(dst=sgpr(token),src0=sgpr(row),src1=6))
    module.add(SSubU32(dst=sgpr(token),src0=sgpr(scratch),src1=sgpr(token)))
    module.add(SBranch(labelName=done.getLabelName()))
    module.add(tail)
    module.add(SSubU32(dst=sgpr(scratch),src0=sgpr(scratch),src1=108))
    module.add(SMulHIU32(dst=sgpr(row),src0=sgpr(scratch),src1="0xcccccccd"))
    module.add(SLShiftRightB32(dst=sgpr(row),src=sgpr(row),shiftHex=2))
    module.add(SMulI32(dst=sgpr(token),src0=sgpr(row),src1=5))
    module.add(SSubU32(dst=sgpr(token),src0=sgpr(scratch),src1=sgpr(token)))
    module.add(SAddU32(dst=sgpr(token),src0=sgpr(token),src1=6))
    module.add(done)

