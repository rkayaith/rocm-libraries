# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native entry-fill emission hooks."""
from tensilelite.Components.Subtile import mxopt

def entry_fill_kernelbodysubtile_5774(kernel, self):
    from tensilelite.KernelWriter import graTileAssignment
    self._mxfp8ExactEntry=True
    self._mxfp8AcceptedGraAtom=graTileAssignment(self,kernel)
    self._mxfp8ExactEntry=False

def entry_fill_assignderivedparameters_2833(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"entry-fill requires specialized-epilogue")
    return True

def entry_fill_emitgeneratedprologue_196():
    pass

def entry_fill_emitgeneratedprologue_215():
    pass

def entry_fill_emitgeneratedprologue_219(module, writer):
    from tensilelite.Components.Subtile.SubtileGREmit import _grComputeSubtileOffsets_legacy
    # Hardware WG input and the native B strip offset share a slot.
    # The saved WG has now been consumed; restore the native strip offset.
    _grComputeSubtileOffsets_legacy(writer,module,writer.states.b.tileInfo)

def entry_fill_emitgeneratedprologue_126(bad, kernel, module, mt0, n128, off, rawWg, writer):
    from rocisa.code import Module
    from rocisa.instruction import SAddCU32, SAddU32, SMovB32, SMulI32
    from tensilelite.Components.Subtile.mxopt.specialized_prologue import specialized_prologue_map_n128
    from rocisa.container import sgpr
    from tensilelite.Components.Subtile.mxopt.common import common_lds_offset
    from tensilelite.Components.Subtile.mxopt.common import common_emit_scale_panels
    from rocisa.instruction import SLShiftRightB32,SMovB64
    writer._mxfp8EntrySavedWg=writer.sgprs['WorkGroup0']
    module.add(SMovB32(dst=sgpr(writer._mxfp8EntrySavedWg),src=sgpr(rawWg)))
    if mt0==16:
        module.add(SLShiftRightB32(dst=sgpr(bad),shiftHex=1,src=sgpr(writer._mxfp8EntrySavedWg)))
    else:
        if n128:
            specialized_prologue_map_n128(writer,kernel,module,writer._mxfp8EntrySavedWg,bad,off)
        else:module.add(SMovB32(dst=sgpr(bad),src=sgpr(writer._mxfp8EntrySavedWg)))
    module.add(SMulI32(dst=sgpr(bad),src0=sgpr(bad),src1=40))
    module.add(SAddU32(dst=sgpr(writer.sgprs['SrdMXSA']),src0=sgpr(writer.sgprs['AddressMXSA']),src1=sgpr(bad)))
    module.add(SAddCU32(dst=sgpr(writer.sgprs['SrdMXSA']+1),src0=sgpr(writer.sgprs['AddressMXSA']+1),src1=0))
    module.add(SMovB32(dst=sgpr(writer.sgprs['SrdMXSA']+2),src=40))
    module.add(SMovB32(dst=sgpr(writer.sgprs['SrdMXSA']+3),src='Srd127_96'))
    module.add(SMovB64(dst=sgpr(writer.sgprs['SrdMXSB'],2),src=sgpr(writer.sgprs['AddressMXSB'],2)))
    if n128:
        module.add(SMulI32(dst=sgpr(off),src0=sgpr('WorkGroup1'),src1=2560))
        module.add(SAddU32(dst=sgpr(writer.sgprs['SrdMXSB']),src0=sgpr(writer.sgprs['SrdMXSB']),src1=sgpr(off)))
        module.add(SAddCU32(dst=sgpr(writer.sgprs['SrdMXSB']+1),src0=sgpr(writer.sgprs['SrdMXSB']+1),src1=0))
    module.add(SMovB32(dst=sgpr(writer.sgprs['SrdMXSB']+2),src=2560 if n128 else 1280))
    module.add(SMovB32(dst=sgpr(writer.sgprs['SrdMXSB']+3),src='Srd127_96'))
    module.add(common_emit_scale_panels(writer,kernel))
    module.add(SMovB64(dst=sgpr(writer.sgprs['SrdB'],2),src=sgpr(writer.sgprs['AddressB'],2)))
    if n128:
        module.add(SMulI32(dst=sgpr(off),src0=sgpr('WorkGroup1'),src1=81920))
        module.add(SAddU32(dst=sgpr(writer.sgprs['SrdB']),src0=sgpr(writer.sgprs['SrdB']),src1=sgpr(off)))
        module.add(SAddCU32(dst=sgpr(writer.sgprs['SrdB']+1),src0=sgpr(writer.sgprs['SrdB']+1),src1=0))
    module.add(SMovB32(dst=sgpr(writer.sgprs['SrdB']+2),src=80896 if n128 else 39936))
    module.add(SMovB32(dst=sgpr(writer.sgprs['SrdB']+3),src='Srd127_96'))
    if kernel.get('MxDescriptorM',4096)==4096 and not n128:
        module.add(SMovB32(dst=sgpr('LocalWriteBaseAddrB'),src=common_lds_offset(writer, 'B')))
    if mxopt.enabled(kernel, 'preshuffle-to-registers'): mxopt.preshuffle_to_registers.preshuffle_to_registers_emitgeneratedprologue_160(module, writer)
    else:
        module.add(writer._mxfp8AcceptedGraAtom)
    writer._mxfp8EntryBModule=Module('native early interleaved window requests')
    module.add(writer._mxfp8EntryBModule)
    module.add(SMovB32(dst=sgpr(rawWg),src=sgpr(writer._mxfp8EntrySavedWg)))

def entry_fill_populate_1110(em, self, tile):
    self.writer._mxfp8NativeEntryB.setdefault(tile,[]).extend(em.instructions)

def entry_fill_populate_instructions_8434(kernel, writer):
    from tensilelite.Components.Subtile.mxopt.common import common_stage_stride
    from rocisa.instruction import SAddU32,SAddCU32,SSubU32,SSubBU32,BufferLoadB128
    from rocisa.container import sgpr
    savedRequests=list(writer._mxfp8PreloadedRequests)
    prefix=(12 if kernel.get("MxDescriptorN",32)==128 and mxopt.enabled(kernel, "prefetch-lookahead") else 8)+3
    writer._mxfp8PreloadedRequests=savedRequests[:prefix]
    m=writer._mxfp8EntryBModule
    from rocisa.code import RegSet
    m.add(RegSet('s','sgprSrdB',writer.sgprs['SrdB']))
    with writer.allocTmpSgpr(5,alignment=4,tag='mxfp8RemainingEntryWeights') as st:
        assert not st.idx <= writer._mxfp8EntrySavedWg < st.idx+5
        for tile in range(2):
            if tile:
                m.add(SAddU32(dst=sgpr('SrdB'),src0=sgpr('SrdB'),src1=256))
                m.add(SAddCU32(dst=sgpr('SrdB+1'),src0=sgpr('SrdB+1'),src1=0))
                m.add(SAddU32(dst=sgpr('LocalWriteBaseAddrB'),src0=sgpr('LocalWriteBaseAddrB'),src1=common_stage_stride(writer, 'B')))
            for inst in writer._mxfp8NativeEntryB[tile]:
                m.add(inst)
                if isinstance(inst,BufferLoadB128):
                    writer._mxfp8PreloadedRequests.append(writer._mxfp8Requests[id(inst)][1])
            if mxopt.enabled(kernel, 'prefetch-lookahead'): mxopt.prefetch_lookahead.prefetch_lookahead_populate_instructions_8455(kernel, m, st, tile, writer)
    writer._mxfp8PreloadedRequests.extend(savedRequests[prefix:])
    m.add(SSubU32(dst=sgpr('SrdB'),src0=sgpr('SrdB'),src1=256))
    m.add(SSubBU32(dst=sgpr('SrdB+1'),src0=sgpr('SrdB+1'),src1=0))
    m.add(SSubU32(dst=sgpr('LocalWriteBaseAddrB'),src0=sgpr('LocalWriteBaseAddrB'),src1=common_stage_stride(writer, 'B')))


from .common import common_lds_offset, common_stage_stride
