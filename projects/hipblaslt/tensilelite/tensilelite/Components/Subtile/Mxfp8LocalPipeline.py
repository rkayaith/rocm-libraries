# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Operand-aware local completion in the native fixed-owner schedule."""
from rocisa.code import Label
from rocisa.container import RegisterContainer
from rocisa.instruction import SWaitCnt,Instruction,DSLoadB32,DSLoadB64,DSLoadB128,MFMAInstruction,MXMFMAInstruction


def regs(arg):
    if not isinstance(arg,RegisterContainer) or arg.regType!='v' or not isinstance(arg.regIdx,int):return set()
    return set(range(arg.regIdx,arg.regIdx+arg.regNum))


def reads(inst):
    if not isinstance(inst,Instruction):return set()
    return set().union(*(regs(r) for r in inst.getParams()[1:]))


def partialWaits(module, includeMfmaOperands=False):
    items=list(module.flatitems());queue=[];out=[]
    for i,inst in enumerate(items):
        if isinstance(inst,Label):queue=[]
        if isinstance(inst,(DSLoadB32,DSLoadB64,DSLoadB128)):
            queue.append(regs(inst.dst))
        if isinstance(inst,SWaitCnt) and inst.dscnt==0:
            use=set()
            for nxt in items[i+1:]:
                if isinstance(nxt,Label):break
                use |= reads(nxt)&set().union(*queue) if queue else set()
                # Scale extraction precedes MFMA. Its first SA read is not a
                # completion frontier for the other SA word and the SB operand.
                if includeMfmaOperands:
                    if isinstance(nxt,(MFMAInstruction,MXMFMAInstruction)):break
                    if isinstance(nxt,(DSLoadB32,DSLoadB64,DSLoadB128,SWaitCnt)):break
                elif use:break
            last=max((j for j,r in enumerate(queue) if r&use),default=-1)
            if last>=0:
                cnt=min(15,len(queue)-last-1)
                inst=SWaitCnt(dscnt=cnt,vlcnt=inst.vlcnt,vscnt=inst.vscnt,kmcnt=inst.kmcnt,comment='native current operand LDS completion')
                queue=queue[last+1:]
            else:queue=[]
        out.append(inst)
    module.setItems(out);return module


def prefetchHalf(module,reads):
    """Place the next half's native mapped atoms after its LR base advances."""
    from rocisa.instruction import MFMAInstruction,MXMFMAInstruction
    items=list(module.flatitems())
    last=max(i for i,x in enumerate(items) if isinstance(x,(MFMAInstruction,MXMFMAInstruction)))
    items[last:last]=reads
    module.setItems(items);return module
