# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Issue the first three register weight tiles before generic geometry."""
from rocisa.code import Label
from contextlib import nullcontext
from types import SimpleNamespace
from tensilelite.Components.Subtile import mxopt
from rocisa.container import sgpr, vgpr, MUBUFModifiers
from rocisa.instruction import (SMovB32, SWaitCnt, SCmpEQU32, SCBranchSCC0,
    SLShiftRightB32, SAndB32, SMulI32, SAddU32, SAddCU32, SCSelectB32,
    VAndB32, VLShiftRightB32, VMulU32U24, VLShiftLeftAddU32, BufferLoadB128)

from tensilelite.Components.Subtile.Kernel import RegisterTileInfo

def prologue_trim_mt128_gate(kernel):
    return (mxopt.common.common_has_m25600_n32_output(kernel)
        and kernel['MacroTile0'] == 128 and kernel['MacroTile1'] == 32
        and kernel['DepthU'] == 256 and kernel['NumThreads'] == 256)


def prologue_trim_mt128_allocate(writer, module):
    base = writer.vgprPool.checkOutAligned(128, 4, tag='mxopt early weight banks', preventOverflow=False)
    writer._mxoptEarlyWeightLease = base
    writer._mxoptEarlyWeightBanks = []
    for bank in range(4):
        tiles = []
        for tile in range(4):
            reg = RegisterTileInfo(writer.vgprPool)
            for offset in range(8):
                reg.append(base+bank*32+tile*8+offset)
            tiles.append(reg)
        writer._mxoptEarlyWeightBanks.append(tiles)
    module.add(writer.defineSgpr('MxoptEarlyWeights', 1))
    if mxopt.enabled(writer.states.kernel, 'specialized-prologue'):
        mxopt.specialized_prologue.specialized_prologue_mt128_allocate(writer, module)


def prologue_trim_mt128_issue(writer, kernel, module, entry_sgprs=None, raw_workgroup=None):
    reject = Label(writer.labels.getNameInc('MxoptEarlyWeightsReject'), '')
    module.add(SMovB32(dst=sgpr('MxoptEarlyWeights'), src=0))
    if raw_workgroup is None:
        if mxopt.enabled(kernel, 'specialized-prologue'):
            module.add(SMovB32(dst=sgpr('MxoptSpecializedEntry'),src=0))
        module.add(SWaitCnt(kmcnt=0, comment='prologue-trim: native argument readiness'))
        for name, value in [('SizeI',25600), ('SizeJ',32), ('SizeL',6144), ('StrideA0I',6144)]:
            module.add(SCmpEQU32(src0=sgpr(name), src1=value))
            module.add(SCBranchSCC0(labelName=reject.getLabelName()))
    workgroup = 'WorkGroup0' if raw_workgroup is None else raw_workgroup
    address = writer.vgprPool.checkOut(2, tag='mxopt early weight address')
    lease_context=(writer.allocTmpSgpr(6,alignment=4,tag='mxopt early weight SRD')
        if entry_sgprs is None else nullcontext(SimpleNamespace(idx=entry_sgprs)))
    with lease_context as lease:
        srd, offset, group = lease.idx, lease.idx+4, lease.idx+5
        if raw_workgroup is None:
            # Generic entry remaps from the launch header, which can reject the compiled exact entry.
            module.add(SCmpEQU32(src0=sgpr('WGM'),src1=0x40020010))
            module.add(SCSelectB32(dst=sgpr(offset),src0=1,src1=3))
            module.add(SCSelectB32(dst=sgpr(group),src0=1,src1=7))
            module.add(SCSelectB32(dst=sgpr(srd+2),src0=100,src1=25))
            module.add(SLShiftRightB32(dst=sgpr(offset),src=sgpr(workgroup),shiftHex=sgpr(offset)))
            module.add(SAndB32(dst=sgpr(group),src0=sgpr(group),src1=sgpr(workgroup)))
            module.add(SMulI32(dst=sgpr(group),src0=sgpr(group),src1=sgpr(srd+2)))
        else:
            xcc = kernel['WorkGroupMappingXCC']
            module.add(SLShiftRightB32(dst=sgpr(offset), src=sgpr(workgroup), shiftHex=xcc.bit_length()-1))
            module.add(SAndB32(dst=sgpr(group), src0=xcc-1, src1=sgpr(workgroup)))
            module.add(SMulI32(dst=sgpr(group), src0=sgpr(group), src1=200//xcc))
        module.add(SAddU32(dst=sgpr(offset), src0=sgpr(offset), src1=sgpr(group)))
        if raw_workgroup is not None:
            module.add(SMovB32(dst=sgpr(lease.idx+6),src=sgpr(offset)))
        module.add(SMulI32(dst=sgpr(offset), src0=sgpr(offset), src1=128*6144))
        module.add(SAddU32(dst=sgpr(srd), src0=sgpr('AddressA'), src1=sgpr(offset)))
        module.add(SAddCU32(dst=sgpr(srd+1), src0=sgpr('AddressA+1'), src1=0))
        module.add(SMovB32(dst=sgpr(srd+2), src=128*6144))
        module.add(SMovB32(dst=sgpr(srd+3), src='Srd127_96'))
        module.add(SMovB32(dst=sgpr(group), src=16*6144))
        module.add(VLShiftRightB32(dst=vgpr(address), shiftHex=6, src=vgpr('Serial')))
        module.add(VMulU32U24(dst=vgpr(address), src0=32*6144, src1=vgpr(address)))
        module.add(VAndB32(dst=vgpr(address+1), src0=63, src1=vgpr('Serial')))
        module.add(VLShiftLeftAddU32(dst=vgpr(address), src0=vgpr(address+1), shiftHex=4, src1=vgpr(address)))
        for tile in range(3):
            for half in range(2):
                for free_group in range(2):
                    for chunk in range(2):
                        reg = list(writer._mxoptEarlyWeightBanks[tile][half*2+free_group])[chunk*4]
                        module.add(BufferLoadB128(dst=vgpr(reg,4), vaddr=vgpr(address), saddr=sgpr(srd,4),
                            soffset=0 if free_group == 0 else sgpr(group),
                            mubuf=MUBUFModifiers(offen=True,nt=True,offset12=half*2048+chunk*1024)))
            module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=4096))
            module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
    writer.vgprPool.checkIn(address)
    module.add(SMovB32(dst=sgpr('MxoptEarlyWeights'),src=1))
    module.add(reject)
