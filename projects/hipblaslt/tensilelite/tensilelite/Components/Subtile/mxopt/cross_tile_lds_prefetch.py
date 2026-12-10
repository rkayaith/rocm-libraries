# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native cross-tile-lds-prefetch emission hooks."""
from tensilelite.Components.Subtile import mxopt

from rocisa.code import Label
from rocisa.container import RegisterContainer
from rocisa.instruction import SWaitCnt,Instruction,DSLoadB32,DSLoadB64,DSLoadB128,MFMAInstruction,MXMFMAInstruction
def cross_tile_lds_prefetch_defineandresources_4013(self):
    self._mxfp8CrossBRegs=self.vgprPool.checkOutAligned(32,4,tag='mxfp8CrossHalfB')
    self._mxfp8CrossHalfReads={}

def cross_tile_lds_prefetch_assignderivedparameters_2848(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"cross-tile-lds-prefetch requires native interleaved register weights")
    return True

def cross_tile_lds_prefetch_populate_1048(em, self):
    t=self._mxfp8FixedTile
    self.writer._mxfp8CrossHalfReads.setdefault(t,[]).extend(em.instructions)
    if t>0:em.instructions=[]

def cross_tile_lds_prefetch_emit_mfma_198(b, self):
    from tensilelite.Components.Subtile.Kernel import RegisterTileInfo
    bTile=RegisterTileInfo(self.writer.vgprPool)
    for r in range(8):
        bTile.append(self.writer._mxfp8CrossBRegs+(self._mxfp8FixedTile%2)*16+b*8+r)
    return bTile

def cross_tile_lds_prefetch_emit_lr_285(self, tileId):
    from tensilelite.Components.Subtile.Kernel import RegisterTileInfo
    dstTile=RegisterTileInfo(self.writer.vgprPool)
    for r in range(8):
        dstTile.append(self.writer._mxfp8CrossBRegs+(self._mxfp8FixedTile%2)*16+tileId*8+r)
    return dstTile

def cross_tile_lds_prefetch_mainloop_1774(writer):
    writer.vgprPool.checkIn(writer._mxfp8CrossBRegs)

def cross_tile_lds_prefetch_emitmxfp8fixedfivetiles_7829(body, tile, writer):
    from tensilelite.Components.Subtile.mxopt.cross_tile_lds_prefetch import cross_tile_lds_prefetch_prefetch_half
    body=cross_tile_lds_prefetch_prefetch_half(body,writer._mxfp8CrossHalfReads[tile+1])
    return body

def cross_tile_lds_prefetch_emitmxfp8fixedfivetiles_7838(body, writer):
    from tensilelite.Components.Subtile.mxopt.cross_tile_lds_prefetch import cross_tile_lds_prefetch_prefetch_half
    for inst in writer._mxfp8CrossHalfReads[4]:
        body.add(inst)

def cross_tile_lds_prefetch_prefetch_half(module,reads):
    """Place the next half's native mapped atoms after its LR base advances."""
    from rocisa.instruction import MFMAInstruction,MXMFMAInstruction
    items=list(module.flatitems())
    last=max(i for i,x in enumerate(items) if isinstance(x,(MFMAInstruction,MXMFMAInstruction)))
    items[last:last]=reads
    module.setItems(items);return module

