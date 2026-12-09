# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Three native row-major A tiles issued from the hardware preload entry."""
from rocisa.code import Module, Label
from rocisa.container import sgpr, vgpr, mgpr, MUBUFModifiers
from rocisa.instruction import (SMovB32, SMulI32, SAddU32, SAddCU32, SNop,
    VAndB32, VAddU32, VLShiftLeftB32, VLShiftRightB32, VMulLOU32,
    VReadfirstlaneB32, BufferLoadB128, SCmpEQU32, SCBranchSCC0, SBranch, SWaitCnt)


def emitEarlyWeights(writer, kernel, rawWg):
    if kernel.get('Mxfp8GenRegisterWeights',False):
        from .Mxfp8RegisterWeights import emitEarlyRegisters
        return emitEarlyRegisters(writer,kernel,rawWg)
    module = Module('Mxfp8 native early A')
    writer._mxfp8PreloadedRequests = []
    shuffled=kernel.get('Mxfp8GenPreshuffle',False)
    with writer.allocTmpSgpr(6, alignment=4, tag='mxfp8EarlyAResource') as st:
        srd, stride, wave, tmp = st.idx, st.idx+4, st.idx+5, st.idx+5
        v = writer.vgprPool.checkOut(4, tag='mxfp8EarlyARowMajor')
        addr, row, col, fix = v, v+1, v+2, v+3
        module.add(SMulI32(dst=sgpr(tmp),src0=sgpr(rawWg),src1=kernel["MacroTile0"]*1280))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(writer.sgprs['AddressA']),src1=sgpr(tmp)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(writer.sgprs['AddressA']+1),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=kernel["MacroTile0"]*1280 if shuffled else (kernel["MacroTile0"]-1)*1280+256))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
        module.add(SMovB32(dst=sgpr(stride),src=16 if shuffled else 1280))
        module.add(VLShiftRightB32(dst=vgpr(fix),shiftHex=6,src=vgpr('Serial')))
        module.add(SNop(waitState=0))
        module.add(VReadfirstlaneB32(dst=sgpr(wave),src=vgpr(fix)))
        module.add(VLShiftLeftB32(dst=vgpr(fix),shiftHex=4,src=vgpr(fix)))
        module.add(VAndB32(dst=vgpr(row),src0=63,src1=vgpr('Serial')))
        module.add(VLShiftRightB32(dst=vgpr(row),shiftHex=3,src=vgpr(row)))
        module.add(VAddU32(dst=vgpr(row),src0=vgpr(row),src1=vgpr(fix)))
        module.add(VAndB32(dst=vgpr(col),src0=7,src1=vgpr('Serial')))
        module.add(VLShiftRightB32(dst=vgpr(fix),shiftHex=4,src=vgpr('Serial')))
        module.add(VAndB32(dst=vgpr(fix),src0=1,src1=vgpr(fix)))
        module.add(VLShiftLeftB32(dst=vgpr(fix),shiftHex=2,src=vgpr(fix)))
        from rocisa.instruction import VXorB32, SLShiftLeftB32
        module.add(VXorB32(dst=vgpr(col),src0=vgpr(col),src1=vgpr(fix)))
        module.add(SLShiftLeftB32(dst=sgpr(wave),shiftHex=11,src=sgpr(wave)))
        for tile in range(3):
            for read in range(2):
                if read:
                    module.add(VAddU32(dst=vgpr(row),src0=8,src1=vgpr(row)))
                    module.add(VAndB32(dst=vgpr(fix),src0=3,src1=vgpr(col)))
                    module.add(VAddU32(dst=vgpr(fix),src0=2,src1=vgpr(fix)))
                    module.add(VAndB32(dst=vgpr(fix),src0=3,src1=vgpr(fix)))
                    module.add(VAndB32(dst=vgpr(col),src0=4,src1=vgpr(col)))
                    module.add(VAddU32(dst=vgpr(col),src0=vgpr(col),src1=vgpr(fix)))
                module.add(VMulLOU32(dst=vgpr(addr),src0=sgpr(stride),src1=vgpr(row)))
                module.add(VLShiftLeftB32(dst=vgpr(fix),shiftHex=8 if shuffled else 4,src=vgpr(col)))
                module.add(VAddU32(dst=vgpr(addr),src0=vgpr(addr),src1=vgpr(fix)))
                for half in range(2):
                    module.add(SAddU32(dst=mgpr(0),src0=sgpr(wave),src1=tile*writer.ldsTotalSize+read*1024+half*(kernel["MacroTile0"]*128-(2048 if shuffled else 128))))
                    module.add(SNop(waitState=0))
                    module.add(BufferLoadB128(dst=None,vaddr=vgpr(addr),saddr=sgpr(srd,4),soffset=0,
                        mubuf=MUBUFModifiers(offen=True,lds=True,nt=True,offset12=half*(2048 if shuffled else 128))))
                    writer._mxfp8PreloadedRequests.append(('A',tile,half))
            # Reset the second cooperative row and its rotation for the next tile.
            from rocisa.instruction import VSubU32
            module.add(VSubU32(dst=vgpr(row),src0=vgpr(row),src1=8))
            module.add(VAndB32(dst=vgpr(fix),src0=3,src1=vgpr(col)))
            module.add(VAddU32(dst=vgpr(fix),src0=2,src1=vgpr(fix)))
            module.add(VAndB32(dst=vgpr(fix),src0=3,src1=vgpr(fix)))
            module.add(VAndB32(dst=vgpr(col),src0=4,src1=vgpr(col)))
            module.add(VAddU32(dst=vgpr(col),src0=vgpr(col),src1=vgpr(fix)))
            module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=4096 if shuffled else 256))
            module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
        writer.vgprPool.checkIn(v)
    module.add(SMovB32(dst=sgpr('Mxfp8EarlyA'),src=1))
    return module


def recountEarlyWaits(writer, module, accepted=False):
    """Recount accepted-path VMEM using the emitter's exact request identities."""
    from .Mxfp8RegisterWeights import earlyCount
    out = []
    for inst in module.flatitems():
        record = writer._mxfp8Requests.get(id(inst))
        request = record[1] if record else None
        if request and not (request[0] == 'A' and request[1] < earlyCount(writer.states.kernel) or writer.states.kernel.get('Mxfp8GenScalePreload',False) and request[0] in ('SA','SB') or writer.states.kernel.get('Mxfp8GenEntryFill',False) and request[0]=='B' and request[1]<2):
            writer._mxfp8Issued.append(request)
        record = writer._mxfp8WaitTargets.get(id(inst))
        target = record[1] if record else None
        if target is not None:
            last = max((i for i,q in enumerate(writer._mxfp8Issued)
                        if q[1] < target[0] or q[1] == target[0] and q[2] <= target[1]),default=-1)
            cnt = min(63,len(writer._mxfp8Issued)-last-1)
            if accepted:
                out.append(SWaitCnt(vlcnt=cnt,comment='native accepted request recount'))
                continue
            ordinary = Label(writer.labels.getNameInc('Mxfp8OrdinaryWait'), '')
            done = Label(writer.labels.getNameInc('Mxfp8EarlyWaitDone'), '')
            out.extend([SCmpEQU32(src0=sgpr('Mxfp8EarlyA'),src1=1),
                        SCBranchSCC0(labelName=ordinary.getLabelName()),
                        SWaitCnt(vlcnt=cnt,comment='native early-A request recount'),
                        SBranch(labelName=done.getLabelName()),ordinary,inst,done])
        else:
            out.append(inst)
    module.setItems(out)
    return module


def copyRequestMetadata(writer, original, copied):
    """Keep semantic request identities through native emitted-schedule copies."""
    for srcp,dstp in zip(original,copied):
        for srcg,dstg in zip(srcp,dstp):
            for srcem,dstem in zip(srcg,dstg):
                for src,dst in zip(srcem.instructions,dstem.instructions):
                    for table in (writer._mxfp8Requests,writer._mxfp8WaitTargets):
                        record=table.get(id(src))
                        if record is not None:
                            table[id(dst)]=(dst,record[1])


def recountWholeKWaits(writer,module):
    """Resolve full-stage LDS availability against the emitted request frontier."""
    out=[]
    for inst in module.flatitems():
        record=writer._mxfp8Requests.get(id(inst))
        if record:writer._mxfp8Issued.append(record[1])
        record=writer._mxfp8WaitTargets.get(id(inst))
        if record:
            target=record[1]
            last=max((i for i,q in enumerate(writer._mxfp8Issued) if q[1]<=target[0]),default=-1)
            cnt=min(63,len(writer._mxfp8Issued)-last-1)
            out.append(SWaitCnt(vlcnt=cnt,comment='native whole-K full-stage request frontier'))
        else:out.append(inst)
    module.setItems(out)
    return module


def deferWholeKFrontier(module,emitted):
    """Keep native spreading while placing next-stage reads after the request tail."""
    selected={id(inst) for em in emitted if em.opType in ('wait_gr','sync','lr_inc','lr') for inst in em.instructions}
    items=list(module.flatitems())
    ready=[inst for inst in items if id(inst) in selected]
    rest=[inst for inst in items if id(inst) not in selected]
    loads=[i for i,inst in enumerate(rest) if isinstance(inst,BufferLoadB128)]
    if loads and ready:
        end=loads[-1]+1
        module.setItems(rest[:end]+ready+rest[end:])
    return module
