# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""COL16_4R16 direct operand tiles, preserving native fixed-body GR spreading."""
from rocisa.code import Module
from rocisa.container import sgpr,vgpr,MUBUFModifiers
from rocisa.instruction import SMovB32,SMulI32,SAddU32,SAddCU32,VAndB32,VLShiftLeftB32,VLShiftRightB32,VAddU32,BufferLoadB128,SWaitCnt


def address(writer,module,v):
    twoWave=(writer.states.kernel.get("Mxfp8GenDescriptorM",4096)==8192 or writer.states.kernel.get("Mxfp8GenDescriptorN",32)==128)
    module.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr('Serial')))
    module.add(VLShiftRightB32(dst=vgpr(v+1),shiftHex=4,src=vgpr(v)))
    module.add(VAndB32(dst=vgpr(v),src0=15,src1=vgpr(v)))
    module.add(VLShiftLeftB32(dst=vgpr(v),shiftHex=4,src=vgpr(v)))
    module.add(VLShiftLeftB32(dst=vgpr(v+1),shiftHex=8,src=vgpr(v+1)))
    module.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(v+1)))
    if twoWave:
        from rocisa.instruction import VMulU32U24
        module.add(VLShiftRightB32(dst=vgpr(v+1),shiftHex=6,src=vgpr('Serial')))
        module.add(VMulU32U24(dst=vgpr(v+1),src0=20480,src1=vgpr(v+1)))
        module.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(v+1)))


def earlyCount(kernel):
    return 5 if kernel.get("Mxfp8GenWeightWindow",False) else (2 if kernel.get("Mxfp8GenEntryFill",False) else 3)


def emitEarlyRegisters(writer,kernel,rawWg):
    module=Module('Mxfp8 early register weight tiles')
    writer._mxfp8PreloadedRequests=[]
    with writer.allocTmpSgpr(6,alignment=4,tag='mxfp8RegisterResource') as st:
        srd,tmp=st.idx,st.idx+4
        module.add(SMulI32(dst=sgpr(tmp),src0=sgpr(rawWg),src1=kernel["MacroTile0"]*1280))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(writer.sgprs['AddressA']),src1=sgpr(tmp)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(writer.sgprs['AddressA']+1),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=kernel["MacroTile0"]*1280))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
        v=writer._mxfp8WindowAddress
        address(writer,module,v)
        for t in range((3 if kernel.get("Mxfp8GenDescriptorN",32)==128 and kernel.get("Mxfp8GenWeightWindow",False) else 2) if kernel.get("Mxfp8GenEntryFill",False) else earlyCount(kernel)):
            if t==2 and kernel.get("Mxfp8GenWeightWindow",False) and kernel.get("Mxfp8GenDescriptorN",32)==32:
                module.add(SWaitCnt(kmcnt=0,comment="two early weights; fill remaining window after args"))
            for i in range(4):
                module.add(BufferLoadB128(dst=vgpr(writer._mxfp8WeightRegs+t*16+i*4,4),vaddr=vgpr(v),saddr=sgpr(srd,4),soffset=0,mubuf=MUBUFModifiers(offen=True,nt=True,offset12=i*1024)))
                writer._mxfp8PreloadedRequests.append(('A',t,i//2))
            module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=4096))
            module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
    module.add(SMovB32(dst=sgpr('Mxfp8EarlyA'),src=1))
    return module


def emitRegisterRead(writer,kernel,placement,fixed):
    t=fixed+placement.mtIteration
    if t<earlyCount(kernel) or t>=5:return []
    module=Module('Mxfp8 native spread register weight read')
    v=writer._mxfp8WindowAddress
    h=placement.tiles.subIterK_start
    # The exact owner can issue the whole register tile at its first native
    # spread placement. Its second placement then has no remaining request.
    if h:return []
    for i in range(4):
        module.add(BufferLoadB128(dst=vgpr(writer._mxfp8WeightRegs+t*16+i*4,4),vaddr=vgpr(v),saddr=sgpr('SrdA',4),soffset=0,mubuf=MUBUFModifiers(offen=True,nt=True,offset12=i*1024)))
    return list(module.flatitems())


def emitRemainingEntryRegisters(writer,kernel,tile,srd,initialize=False,record=True):
    """Fill a native register tile between initial activation request groups."""
    module=Module('native interleaved entry register weights')
    tmp=srd+4
    if tile==2 or initialize:
        if kernel.get('Mxfp8GenDescriptorN',32)==128 and tile<4 and not initialize:
            from .Mxfp8GeneratedPrologue import mapN128
            with writer.allocTmpSgpr(1,tag='mxfp8WindowTokenMap') as mapTmp:
                mapN128(writer,kernel,module,writer._mxfp8EntrySavedWg,tmp,mapTmp.idx)
            module.add(SMulI32(dst=sgpr(tmp),src0=sgpr(tmp),src1=kernel["MacroTile0"]*1280))
        else:module.add(SMulI32(dst=sgpr(tmp),src0=sgpr(writer._mxfp8EntrySavedWg),src1=kernel["MacroTile0"]*1280))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(writer.sgprs['AddressA']),src1=sgpr(tmp)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(writer.sgprs['AddressA']+1),src1=0))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=tile*4096))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=kernel["MacroTile0"]*1280))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
    else:
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=4096))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
    for i in range(4):
        inst=BufferLoadB128(dst=vgpr(writer._mxfp8WeightRegs+tile*16+i*4,4),vaddr=vgpr(writer._mxfp8WindowAddress),saddr=sgpr(srd,4),soffset=0,mubuf=MUBUFModifiers(offen=True,nt=True,offset12=i*1024))
        module.add(inst)
        if record:writer._mxfp8PreloadedRequests.append(('A',tile,i//2))
        else:writer._mxfp8Requests[id(inst)]=(inst,('A',tile,i//2))
    return module
