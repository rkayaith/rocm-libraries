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
    from .Mxfp8ExactGeometry import exactLdsOffset,exactStageStride
    module = Module('Mxfp8 native precomputed early A')
    writer._mxfp8PreloadedRequests = []
    shuffled=kernel.get('Mxfp8GenPreshuffle',False)
    from rocisa.instruction import (VBfeU32,VXorB32,VLShiftLeftAddU32,
        VMulU32U24,SLShiftLeftB32)
    with writer.allocTmpSgpr(6,alignment=4,tag='mxfp8EarlyAResource') as st:
        srd,wave,tmp=st.idx,st.idx+4,st.idx+5
        v=writer.vgprPool.checkOut(7,tag='mxfp8EarlyAPrecomputedGeometry')
        addr0,addr1,lane,col,row,bit,rot=range(v,v+7)
        module.add(SMulI32(dst=sgpr(tmp),src0=sgpr(rawWg),src1=kernel['MacroTile0']*1280))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(writer.sgprs['AddressA']),src1=sgpr(tmp)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(writer.sgprs['AddressA']+1),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=kernel['MacroTile0']*1280))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
        module.add(VAndB32(dst=vgpr(lane),src0=63,src1=vgpr('Serial')))
        module.add(VAndB32(dst=vgpr(col),src0=7,src1=vgpr(lane)))
        module.add(VBfeU32(dst=vgpr(bit),src0=vgpr(lane),src1=4,src2=1))
        module.add(VLShiftLeftB32(dst=vgpr(bit),shiftHex=2,src=vgpr(bit)))
        module.add(VXorB32(dst=vgpr(col),src0=vgpr(col),src1=vgpr(bit)))
        module.add(VLShiftRightB32(dst=vgpr(row),shiftHex=3,src=vgpr(lane)))
        module.add(VLShiftRightB32(dst=vgpr(bit),shiftHex=6,src=vgpr('Serial')))
        module.add(SNop(waitState=1,comment='native wave to scalar spacing'))
        module.add(VReadfirstlaneB32(dst=sgpr(wave),src=vgpr(bit)))
        module.add(SLShiftLeftB32(dst=sgpr(wave),shiftHex=11,src=sgpr(wave)))
        module.add(VLShiftLeftAddU32(dst=vgpr(row),src0=vgpr(bit),shiftHex=4,src1=vgpr(row)))
        module.add(VMulU32U24(dst=vgpr(row),src0=16 if shuffled else 1280,src1=vgpr(row)))
        if shuffled and (kernel.get('Mxfp8GenDescriptorM',4096)==8192 or kernel.get('Mxfp8GenDescriptorN',32)==128):
            module.add(VMulU32U24(dst=vgpr(bit),src0=20224,src1=vgpr(bit)))
            module.add(VAddU32(dst=vgpr(row),src0=vgpr(row),src1=vgpr(bit)))
        module.add(VLShiftLeftAddU32(dst=vgpr(addr0),src0=vgpr(col),shiftHex=8 if shuffled else 4,src1=vgpr(row)))
        module.add(VAndB32(dst=vgpr(bit),src0=4,src1=vgpr(col)))
        module.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(col)))
        module.add(VAddU32(dst=vgpr(rot),src0=2,src1=vgpr(rot)))
        module.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(rot)))
        module.add(VAddU32(dst=vgpr(rot),src0=vgpr(rot),src1=vgpr(bit)))
        module.add(VAddU32(dst=vgpr(row),src0=128 if shuffled else 10240,src1=vgpr(row)))
        module.add(VLShiftLeftAddU32(dst=vgpr(addr1),src0=vgpr(rot),shiftHex=8 if shuffled else 4,src1=vgpr(row)))
        for tile in range(3):
            module.add(SMovB32(dst=sgpr(tmp),src=tile*(4096 if shuffled else 256)))
            for read,addr in enumerate((addr0,addr1)):
                for half in range(2):
                    module.add(SAddU32(dst=mgpr(0),src0=sgpr(wave),src1=exactLdsOffset(writer,'A')+tile*exactStageStride(writer,'A')+read*1024+half*(kernel['MacroTile0']*128-(2048 if shuffled else 128))))
                    module.add(SNop(waitState=0))
                    module.add(BufferLoadB128(dst=None,vaddr=vgpr(addr),saddr=sgpr(srd,4),soffset=sgpr(tmp),
                        mubuf=MUBUFModifiers(offen=True,lds=True,nt=True,offset12=half*(2048 if shuffled else 128))))
                    writer._mxfp8PreloadedRequests.append(('A',tile,half))
        writer.vgprPool.checkIn(v)
    module.add(SMovB32(dst=sgpr('Mxfp8EarlyA'),src=1))
    return module


def recountEarlyWaits(writer, module, accepted=False):
    """Recount accepted-path VMEM using the emitter's exact request identities."""
    from .Mxfp8RegisterWeights import earlyCount
    from .Mxfp8ScalePanels import hasAPanel
    out = []
    for inst in module.flatitems():
        record = writer._mxfp8Requests.get(id(inst))
        request = record[1] if record else None
        if request and not (request[0] == 'A' and request[1] < earlyCount(writer.states.kernel) and not (writer.states.kernel.get('Mxfp8GenWeightWindow',False) and request[1]==4) or writer.states.kernel.get('Mxfp8GenScalePreload',False) and request[0] in ('SA','SB') or request[0]=='SA' and hasAPanel(writer.states.kernel) or writer.states.kernel.get('Mxfp8GenEntryFill',False) and request[0]=='B' and request[1]<2):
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
