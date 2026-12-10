# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native mfma-lds-interleave emission hooks."""

from rocisa.code import Label
from rocisa.container import RegisterContainer
from rocisa.instruction import SWaitCnt, Instruction, DSLoadB32, DSLoadB64, DSLoadB128, MFMAInstruction, MXMFMAInstruction
from tensilelite.Components.Subtile import mxopt


def mfma_lds_interleave_reject_missing_register_weights(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"mfma-lds-interleave requires native register weights")
    return True

def mfma_lds_interleave_relax_operand_waits(kernel, module):
    from tensilelite.Components.Subtile.mxopt.mfma_lds_interleave import mfma_lds_interleave_partial_waits
    module=mfma_lds_interleave_partial_waits(module,includeMfmaOperands=kernel.get("MxDescriptorM",4096)==8192 or kernel.get("MxDescriptorN",32)==128)
    return module

def mfma_lds_interleave_regs(arg):
    if not isinstance(arg,RegisterContainer) or arg.regType!='v' or not isinstance(arg.regIdx,int):return set()
    return set(range(arg.regIdx,arg.regIdx+arg.regNum))

def mfma_lds_interleave_reads(inst):
    if not isinstance(inst,Instruction):return set()
    return set().union(*(mfma_lds_interleave_regs(r) for r in inst.getParams()[1:]))

def mfma_lds_interleave_partial_waits(module, includeMfmaOperands=False):
    items=list(module.flatitems());queue=[];out=[]
    for i,inst in enumerate(items):
        if isinstance(inst,Label):queue=[]
        if isinstance(inst,(DSLoadB32,DSLoadB64,DSLoadB128)):
            queue.append(mfma_lds_interleave_regs(inst.dst))
        if isinstance(inst,SWaitCnt) and inst.dscnt==0:
            use=set()
            for nxt in items[i+1:]:
                if isinstance(nxt,Label):break
                use |= mfma_lds_interleave_reads(nxt)&set().union(*queue) if queue else set()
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



def mfma_lds_interleave_validate_dependencies(printRejectionReason, state):
    """Select the reject missing register weights path."""
    return (mxopt.enabled(
        state,
        'mfma-lds-interleave',
    ) and (not mxopt.enabled(
        state,
        'preshuffle-to-registers',
    ))) and mxopt.mfma_lds_interleave.mfma_lds_interleave_reject_missing_register_weights(
            printRejectionReason,
            state,
        )
