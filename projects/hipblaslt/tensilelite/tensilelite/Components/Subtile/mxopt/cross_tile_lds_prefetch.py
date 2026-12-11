# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native cross-tile-lds-prefetch emission hooks."""

from rocisa.instruction import MFMAInstruction, MXMFMAInstruction
from tensilelite.Components.Subtile import mxopt


def cross_tile_lds_prefetch_allocate_weight_half_buffers(self):
    self._mxfp8CrossBRegs=self.vgprPool.checkOutAligned(32,4,tag='mxfp8CrossHalfB')
    self._mxfp8CrossHalfReads={}

def cross_tile_lds_prefetch_reject_missing_interleave(printRejectionReason, state):
    # Import cycle: Solution -> mxopt.common -> Solution.
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"cross-tile-lds-prefetch requires native interleaved register weights")
    return True

def cross_tile_lds_prefetch_retain_weight_half_reads(em, self):
    t=self._mxfp8FixedTile
    self.writer._mxfp8CrossHalfReads.setdefault(t,[]).extend(em.instructions)
    if t>0:em.instructions=[]

def cross_tile_lds_prefetch_weight_half_mfma_registers(b, self):
    # Import cycle: kernel writer -> mxopt hooks -> kernel writer.
    from tensilelite.Components.Subtile.Kernel import RegisterTileInfo
    bTile=RegisterTileInfo(self.writer.vgprPool)
    for r in range(8):
        bTile.append(self.writer._mxfp8CrossBRegs+(self._mxfp8FixedTile%2)*16+b*8+r)
    return bTile

def cross_tile_lds_prefetch_weight_half_read_registers(self, tileId):
    # Import cycle: kernel writer -> mxopt hooks -> kernel writer.
    from tensilelite.Components.Subtile.Kernel import RegisterTileInfo
    dstTile=RegisterTileInfo(self.writer.vgprPool)
    for r in range(8):
        dstTile.append(self.writer._mxfp8CrossBRegs+(self._mxfp8FixedTile%2)*16+tileId*8+r)
    return dstTile

def cross_tile_lds_prefetch_release_weight_half_buffers(writer):
    writer.vgprPool.checkIn(writer._mxfp8CrossBRegs)

def cross_tile_lds_prefetch_insert_next_weight_half(body, tile, writer):
    body=cross_tile_lds_prefetch_prefetch_half(body,writer._mxfp8CrossHalfReads[tile+1])
    return body

def cross_tile_lds_prefetch_append_final_weight_half(body, writer):
    for inst in writer._mxfp8CrossHalfReads[mxopt.common.common_k_stages(writer.states.kernel)-1]:
        body.add(inst)

def cross_tile_lds_prefetch_prefetch_half(module,reads):
    """Place the next half's native mapped atoms after its LR base advances."""
    items=list(module.flatitems())
    last=max(i for i,x in enumerate(items) if isinstance(x,(MFMAInstruction,MXMFMAInstruction)))
    items[last:last]=reads
    module.setItems(items);return module



def cross_tile_lds_prefetch_validate_dependencies(printRejectionReason, state):
    """Select the reject missing interleave path."""
    return (mxopt.enabled(
        state,
        'cross-tile-lds-prefetch',
    ) and (not mxopt.enabled(
        state,
        'mfma-lds-interleave',
    ))) and mxopt.cross_tile_lds_prefetch.cross_tile_lds_prefetch_reject_missing_interleave(
            printRejectionReason,
            state,
        )


def cross_tile_lds_prefetch_can_weight_half_mfma_registers(subIterK, self):
    """Select the weight half mfma registers path."""
    return getattr(self, '_mxfp8FixedTile', None) is not None and subIterK == 1


def cross_tile_lds_prefetch_can_weight_half_read_registers(tensor, self, placement):
    """Select the weight half read registers path."""
    return tensor == 'B' and getattr(self, '_mxfp8FixedTile', None) is not None and (placement.tiles.subIterK_start == 1)


def cross_tile_lds_prefetch_can_retain_weight_half_reads(self, em):
    """Select the retain weight half reads path."""
    return getattr(self, '_mxfp8FixedTile', None) is not None and em.opType == 'lr' and (em.source.tensor == 'B') and (em.source.tiles.subIterK_start == 1)
