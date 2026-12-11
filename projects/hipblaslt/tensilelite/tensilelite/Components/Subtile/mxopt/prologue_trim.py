# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Issue the first three register weight tiles before generic geometry."""
from rocisa.code import Label
from contextlib import nullcontext
from types import SimpleNamespace
from tensilelite.Components.Subtile import mxopt
from rocisa.container import sgpr, vgpr, MUBUFModifiers
from rocisa.instruction import (SBranch, SMovB32, SWaitCnt, SCmpEQU32, SCBranchSCC0,
    SLShiftRightB32, SAndB32, SMulI32, SAddU32, SAddCU32, SCSelectB32,
    VAndB32, VLShiftRightB32, VMulU32U24, VLShiftLeftB32, VAddU32, VLShiftLeftAddU32, BufferLoadB128)

from tensilelite.Components.Subtile.Kernel import RegisterTileInfo

from rocisa.code import Module
from rocisa.instruction import SMovB64, VBfeU32, VMovB32, VMulLOU32, VOrB32, VXorB32

def prologue_trim_mt128_gate(kernel):
    return (mxopt.common.common_has_m25600_n32_output(kernel)
        and mxopt.common.common_has_mt128_n32_tile(kernel)
        and kernel['DepthU'] == 256)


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




def prologue_trim_mt16_gate(kernel):
    return mxopt.variant(kernel, 'prologue-trim') == 'mt16' and mxopt.common.common_mt16_config(kernel)


def prologue_trim_mt16_setup(writer, kernel):
    module = Module('prologue-trim MT16 closed-form setup')
    module.add(SCmpEQU32(src0=sgpr(5),src1=0))
    module.add(SCBranchSCC0(labelName='label_MT16_SetupGeneric'))
    module.add(SCmpEQU32(src0=sgpr(46),src1=1))
    module.add(SCBranchSCC0(labelName='label_MT16_SetupGeneric'))
    module.add(SCmpEQU32(src0=sgpr(19),src1=5120))
    module.add(SCBranchSCC0(labelName='label_MT16_SetupGeneric'))
    module.add(SCmpEQU32(src0=sgpr(28),src1=5120))
    module.add(SCBranchSCC0(labelName='label_MT16_SetupGeneric'))
    module.add(SCmpEQU32(src0=sgpr(32),src1=5120))
    module.add(SCBranchSCC0(labelName='label_MT16_SetupGeneric'))
    module.add(SAndB32(dst=sgpr(77),src0=sgpr(16),src1=15))
    module.add(SCmpEQU32(src0=sgpr(77),src1=0))
    module.add(SCBranchSCC0(labelName='label_MT16_SetupGeneric'))
    module.add(SCmpEQU32(src0=sgpr(17),src1=32))
    module.add(SCBranchSCC0(labelName='label_MT16_SetupGeneric'))
    module.add(SMovB32(dst=sgpr(56),src=0))
    module.add(SMovB32(dst=sgpr(55),src=16384))
    module.add(SMovB32(dst=sgpr(54),src=32768))
    module.add(SMovB32(dst=sgpr(53),src=33792))
    module.add(SMovB32(dst=sgpr(52),src=34816))
    module.add(SMovB32(dst=sgpr(51),src=34816))
    module.add(SMovB32(dst=sgpr(50),src=100352))
    module.add(SMovB32(dst=sgpr(49),src=100352))
    module.add(SAndB32(dst=sgpr(48),src0=sgpr(2),src1=1))
    module.add(SAndB32(dst=sgpr(47),src0=sgpr(3),src1=1))
    module.add(SMulI32(dst=sgpr(77),src0=sgpr(2),src1=81920))
    module.add(SAddU32(dst=sgpr(60),src0=sgpr(20),src1=sgpr(77)))
    module.add(SAddCU32(dst=sgpr(61),src0=sgpr(21),src1=0))
    module.add(SMovB32(dst=sgpr(62),src=77824))
    module.add(SMovB32(dst=sgpr(63),src=0x20000))
    module.add(SMulI32(dst=sgpr(77),src0=sgpr(3),src1=81920))
    module.add(SAddU32(dst=sgpr(64),src0=sgpr(24),src1=sgpr(77)))
    module.add(SAddCU32(dst=sgpr(65),src0=sgpr(25),src1=0))
    module.add(SMovB32(dst=sgpr(66),src=77824))
    module.add(SMovB32(dst=sgpr(67),src=0x20000))
    module.add(SLShiftRightB32(dst=sgpr(77),src=sgpr(2),shiftHex=1))
    module.add(SMulI32(dst=sgpr(77),src0=sgpr(77),src1=5120))
    module.add(SAddU32(dst=sgpr(68),src0=sgpr(22),src1=sgpr(77)))
    module.add(SAddCU32(dst=sgpr(69),src0=sgpr(23),src1=0))
    module.add(SMovB32(dst=sgpr(70),src=1024))
    module.add(SMovB32(dst=sgpr(71),src=0x20000))
    module.add(SMovB64(dst=sgpr(72,2),src=sgpr(26,2)))
    module.add(SMovB32(dst=sgpr(74),src=1024))
    module.add(SMovB32(dst=sgpr(75),src=0x20000))
    module.add(VLShiftRightB32(dst=vgpr(23),shiftHex=3,src=vgpr(0)))
    module.add(VAndB32(dst=vgpr(21),src0=7,src1=vgpr(0)))
    module.add(VBfeU32(dst=vgpr(24),src0=vgpr(0),src1=4,src2=1))
    module.add(VLShiftLeftB32(dst=vgpr(24),shiftHex=2,src=vgpr(24)))
    module.add(VXorB32(dst=vgpr(21),src0=vgpr(21),src1=vgpr(24)))
    module.add(VLShiftLeftB32(dst=vgpr(24),shiftHex=4,src=vgpr(21)))
    module.add(SMovB32(dst=sgpr(77),src=5120))
    module.add(VMulLOU32(dst=vgpr(25),src0=sgpr(77),src1=vgpr(23)))
    module.add(VAddU32(dst=vgpr(1),src0=vgpr(24),src1=vgpr(25)))
    module.add(VAndB32(dst=vgpr(24),src0=4,src1=vgpr(21)))
    module.add(VAddU32(dst=vgpr(21),src0=2,src1=vgpr(21)))
    module.add(VAndB32(dst=vgpr(21),src0=3,src1=vgpr(21)))
    module.add(VOrB32(dst=vgpr(21),src0=vgpr(21),src1=vgpr(24)))
    module.add(VLShiftLeftB32(dst=vgpr(21),shiftHex=4,src=vgpr(21)))
    module.add(VAddU32(dst=vgpr(25),src0=40960,src1=vgpr(25)))
    module.add(VAddU32(dst=vgpr(2),src0=vgpr(21),src1=vgpr(25)))
    module.add(VMovB32(dst=vgpr(7),src=vgpr(1)))
    module.add(VMovB32(dst=vgpr(8),src=vgpr(2)))
    module.add(VAndB32(dst=vgpr(21),src0=15,src1=vgpr(0)))
    module.add(VLShiftRightB32(dst=vgpr(22),shiftHex=4,src=vgpr(0)))
    module.add(VLShiftRightB32(dst=vgpr(23),shiftHex=3,src=vgpr(21)))
    module.add(VLShiftLeftB32(dst=vgpr(23),shiftHex=1,src=vgpr(23)))
    module.add(VAddU32(dst=vgpr(25),src0=vgpr(22),src1=vgpr(23)))
    module.add(VAndB32(dst=vgpr(25),src0=3,src1=vgpr(25)))
    module.add(VLShiftRightB32(dst=vgpr(23),shiftHex=1,src=vgpr(21)))
    module.add(VAndB32(dst=vgpr(23),src0=1,src1=vgpr(23)))
    module.add(VLShiftLeftB32(dst=vgpr(23),shiftHex=2,src=vgpr(23)))
    module.add(VOrB32(dst=vgpr(25),src0=vgpr(25),src1=vgpr(23)))
    module.add(VLShiftLeftB32(dst=vgpr(24),shiftHex=7,src=vgpr(21)))
    module.add(VLShiftLeftB32(dst=vgpr(3),shiftHex=4,src=vgpr(25)))
    module.add(VAddU32(dst=vgpr(3),src0=vgpr(3),src1=vgpr(24)))
    module.add(VXorB32(dst=vgpr(5),src0=64,src1=vgpr(3)))
    module.add(VAddU32(dst=vgpr(9),src0=16384,src1=vgpr(3)))
    module.add(VAddU32(dst=vgpr(11),src0=16384,src1=vgpr(5)))
    module.add(SMovB32(dst=sgpr(77),src=34816))
    module.add(VAddU32(dst=vgpr(4),src0=vgpr(3),src1=sgpr(77)))
    module.add(VXorB32(dst=vgpr(4),src0=vgpr(3),src1=vgpr(4)))
    module.add(VAddU32(dst=vgpr(6),src0=vgpr(5),src1=sgpr(77)))
    module.add(VXorB32(dst=vgpr(6),src0=vgpr(5),src1=vgpr(6)))
    module.add(VAddU32(dst=vgpr(10),src0=vgpr(9),src1=sgpr(77)))
    module.add(VXorB32(dst=vgpr(10),src0=vgpr(9),src1=vgpr(10)))
    module.add(VAddU32(dst=vgpr(12),src0=vgpr(11),src1=sgpr(77)))
    module.add(VXorB32(dst=vgpr(12),src0=vgpr(11),src1=vgpr(12)))
    module.add(VLShiftLeftB32(dst=vgpr(13),shiftHex=4,src=vgpr(0)))
    module.add(VMovB32(dst=vgpr(17),src=vgpr(13)))
    module.add(VLShiftLeftB32(dst=vgpr(21),shiftHex=2,src=vgpr(0)))
    module.add(VAddU32(dst=vgpr(15),src0=32768,src1=vgpr(21)))
    module.add(VAddU32(dst=vgpr(19),src0=33792,src1=vgpr(21)))
    module.add(VMovB32(dst=vgpr(14),src=sgpr(48)))
    module.add(SMovB32(dst=sgpr(78),src=0x3010301))
    module.add(VMulLOU32(dst=vgpr(14),src0=sgpr(78),src1=vgpr(14)))
    module.add(VAddU32(dst=vgpr(14),src0=0x3020100,src1=vgpr(14)))
    module.add(VMovB32(dst=vgpr(18),src=sgpr(47)))
    module.add(VMulLOU32(dst=vgpr(18),src0=sgpr(78),src1=vgpr(18)))
    module.add(VAddU32(dst=vgpr(18),src0=0x3020100,src1=vgpr(18)))
    module.add(VAddU32(dst=vgpr(16),src0=vgpr(15),src1=sgpr(77)))
    module.add(VXorB32(dst=vgpr(16),src0=vgpr(15),src1=vgpr(16)))
    module.add(VAddU32(dst=vgpr(20),src0=vgpr(19),src1=sgpr(77)))
    module.add(VXorB32(dst=vgpr(20),src0=vgpr(19),src1=vgpr(20)))
    module.add(SMovB32(dst=sgpr(12),src=5))
    module.add(SBranch(labelName='label_GSU_1'))
    module.add(Label('MT16_SetupGeneric', ''))
    return module


def prologue_trim_mt16_scale_span(writer, kernel):
    module = Module('prologue-trim MT16 scale span')
    fallback = Label('MxoptMt16TrimGeneric', '')
    for register,value in [('SizeL',5120),('GSU',1),('WGM',0x40010001)]:
        module.add(SCmpEQU32(src0=sgpr(register),src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    module.add(SMovB32(dst=sgpr('ScaleGroupSpanMXSA'),src=5120))
    module.add(SMovB32(dst=sgpr('ScaleGroupSpanMXSB'),src=5120))
    module.add(SMovB64(dst=sgpr(6,2),src=0))
    module.add(SMovB32(dst=sgpr(8),src=1))
    module.add(SMovB32(dst=sgpr(9),src=1))
    module.add(SBranch(labelName='label_WGM'))
    module.add(fallback)
    return module


def prologue_trim_n512_entry_atoms(kernel, atoms):
    """Full-row copies and whole scale panels replace native GR/write setup."""
    if (mxopt.variant(kernel,'prologue-trim') == 'n512'
            and mxopt.lds_ring.lds_ring_n512_gate(kernel)
            and mxopt.variant(kernel,'wide-row-activation-copies') == 'n512'
            and mxopt.variant(kernel,'scale-preload') == 'n512'):
        assert len(atoms)==7
        return atoms[6:]
    return atoms
