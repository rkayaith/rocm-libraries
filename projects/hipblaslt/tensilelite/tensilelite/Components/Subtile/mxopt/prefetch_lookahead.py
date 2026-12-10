# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native prefetch-lookahead emission hooks."""
from tensilelite.Components.Subtile import mxopt

def prefetch_lookahead_assignderivedparameters_2836(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"prefetch-lookahead requires entry-fill")
    return True

def prefetch_lookahead_emitearlyregisters_41(module):
    from rocisa.instruction import SWaitCnt
    module.add(SWaitCnt(kmcnt=0,comment="two early weights; fill remaining window after args"))

def prefetch_lookahead_emit_gr_inc_608():
    return []

def prefetch_lookahead_populate_instructions_8455(kernel, m, st, tile, writer):
    from tensilelite.Components.Subtile.mxopt.preshuffle_to_registers import preshuffle_to_registers_emit_remaining_entry_registers
    for t in ([] if kernel.get('MxDescriptorN',32)==128 else ([tile+2] if kernel.get('MxDescriptorM',4096)==8192 else ([] if tile==0 else [2,3]))):
        m.add(preshuffle_to_registers_emit_remaining_entry_registers(writer,kernel,t,st.idx))

def prefetch_lookahead_emitmxfp8activationseed_7772(kernel, module, writer):
    from tensilelite.Components.Subtile.mxopt.preshuffle_to_registers import preshuffle_to_registers_emit_remaining_entry_registers
    with writer.allocTmpSgpr(5,alignment=4,tag="mxfp8FinalWindowWeight") as st:
        if kernel.get('MxDescriptorN',32)==128:
            module.add(preshuffle_to_registers_emit_remaining_entry_registers(writer,kernel,3,st.idx,initialize=True,record=False))
            module.add(preshuffle_to_registers_emit_remaining_entry_registers(writer,kernel,4,st.idx,record=False))
        else:module.add(preshuffle_to_registers_emit_remaining_entry_registers(writer,kernel,4,st.idx,initialize=True,record=False))

