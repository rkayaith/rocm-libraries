# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native prefetch-lookahead emission hooks."""

from tensilelite.Components.Subtile import mxopt


def prefetch_lookahead_reject_missing_entry_fill(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"prefetch-lookahead requires entry-fill")
    return True

def prefetch_lookahead_wait_for_early_weights(module):
    from rocisa.instruction import SWaitCnt
    module.add(SWaitCnt(kmcnt=0,comment="two early weights; fill remaining window after args"))


def prefetch_lookahead_fill_interleaved_weight_tiles(kernel, m, st, tile, writer):
    from tensilelite.Components.Subtile.mxopt.preshuffle_to_registers import preshuffle_to_registers_load_remaining_entry_weights
    for t in ([] if kernel.get('MxDescriptorN',32)==128 else ([tile+2] if kernel.get('MxDescriptorM',4096)==8192 else ([] if tile==0 else [2,3]))):
        m.add(preshuffle_to_registers_load_remaining_entry_weights(writer,kernel,t,st.idx))

def prefetch_lookahead_fill_final_weight_window(kernel, module, writer):
    from tensilelite.Components.Subtile.mxopt.preshuffle_to_registers import preshuffle_to_registers_load_remaining_entry_weights
    with writer.allocTmpSgpr(5,alignment=4,tag="mxfp8FinalWindowWeight") as st:
        if kernel.get('MxDescriptorN',32)==128:
            module.add(preshuffle_to_registers_load_remaining_entry_weights(writer,kernel,3,st.idx,initialize=True,record=False))
            module.add(preshuffle_to_registers_load_remaining_entry_weights(writer,kernel,4,st.idx,record=False))
        else:module.add(preshuffle_to_registers_load_remaining_entry_weights(writer,kernel,4,st.idx,initialize=True,record=False))



def prefetch_lookahead_validate_dependencies(printRejectionReason, state):
    """Select the reject missing entry fill path."""
    return (mxopt.enabled(
        state,
        'prefetch-lookahead',
    ) and (not mxopt.enabled(
        state,
        'entry-fill',
    ))) and mxopt.prefetch_lookahead.prefetch_lookahead_reject_missing_entry_fill(
            printRejectionReason,
            state,
        )


def prefetch_lookahead_can_skip_weight_pointer_updates(tensor, self):
    """Select the emit gr inc path."""
    return tensor == 'A' and getattr(self, '_mxfp8FixedTile', None) is not None


def prefetch_lookahead_wait_for_early_weights_applies(t, kernel):
    """Select wait for early weights for this schedule."""
    return t == 2 and kernel.get('MxDescriptorN', 32) == 32
