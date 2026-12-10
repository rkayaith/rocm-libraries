# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Separate cross-wave activation and wave-local operand completion."""
from rocisa.container import sgpr, vgpr, MUBUFModifiers
from rocisa.instruction import VAndB32, VLShiftLeftB32, BufferLoadB32, SWaitCnt

from .lds_ring import lds_ring_mt128_frontier
from tensilelite.Components.Subtile.Kernel import RegisterTileInfo

def decoupled_weight_waits_mt128_allocate(writer, module, state):
    base = writer.vgprPool.checkOut(4, tag='mxopt direct activation scale banks', preventOverflow=False)
    state.update(sb_lease=base, sb_address=base, sb_buffers=[base+1, base+2, base+3])
    module.add(VAndB32(dst=vgpr(base), src0=63, src1=vgpr('Serial')))
    module.add(VLShiftLeftB32(dst=vgpr(base), shiftHex=2, src=vgpr(base)))


def decoupled_weight_waits_mt128_scale_read(state):
    tile = state.get('issue_activation_tile', state['issue_tile'])
    return BufferLoadB32(dst=vgpr(state['sb_buffers'][tile%3]),
        vaddr=vgpr(state['sb_address']), saddr=sgpr('SrdMXSB',4), soffset=0,
        mubuf=MUBUFModifiers(offen=True))


def decoupled_weight_waits_mt128_operand_wait(module, state):
    module.add(SWaitCnt(vlcnt=lds_ring_mt128_frontier(state, ('A',) if 'sb_panel_address' in state else ('A', 'SB')),
        comment='decoupled-weight-waits: this wave weights and scales'))


def decoupled_weight_waits_mt128_scale_tiles(writer, state):
    if 'sb_panel_address' in state:
        return state['emitter'].vgprTilesSB
    tile = RegisterTileInfo(writer.vgprPool)
    tile.append(state['sb_buffers'][state['current_tile']%3])
    return [tile, tile]
