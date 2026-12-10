# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native preshuffle-to-registers emission hooks."""
from tensilelite.Components.Subtile import mxopt

from rocisa.code import Module
from rocisa.container import sgpr,vgpr,MUBUFModifiers
from rocisa.instruction import SMovB32,SMulI32,SAddU32,SAddCU32,VAndB32,VLShiftLeftB32,VLShiftRightB32,VAddU32,BufferLoadB128,SWaitCnt
def preshuffle_to_registers_defineandresources_4016(self):
    self._mxfp8WindowAddress=self.vgprPool.checkOut(2,tag='mxfp8EntryWindowAddress')

def preshuffle_to_registers_defineandresources_4018(self):
    self._mxfp8WeightRegs=self.vgprPool.checkOutAligned(80,4,tag='mxfp8WholeKWeightTiles')

def preshuffle_to_registers_emitfusedstoreguard_20806(module):
    return module

def preshuffle_to_registers_assignderivedparameters_2854(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"preshuffle-to-registers requires native COL16_4R16 one-wave chain")
    return True

def preshuffle_to_registers_emitgeneratedprologue_113(fields):
    fields.append(('PostLoopFusedStore',1))

def preshuffle_to_registers_emitgeneratedprologue_49(bad, module, rawWg):
    from rocisa.instruction import SOrB32
    from rocisa.container import sgpr
    module.add(SOrB32(dst=sgpr(bad),src0=sgpr(rawWg+1),src1=sgpr(rawWg+2)))

def preshuffle_to_registers_emitgeneratedprologue_160(module, writer):
    from rocisa.instruction import SMovB32
    from rocisa.container import sgpr
    for i,rl in enumerate(writer.states.b.tileInfo.localSubtilesRegister):
        for index in rl:module.add(SMovB32(dst=sgpr(index),src=i*20480))

def preshuffle_to_registers_scaleglobaladdresses_100(m):
    return m

def preshuffle_to_registers_localwriteaddresses_119(m, writer):
    from tensilelite.Components.Subtile.mxopt.common import common_lds_offset
    from rocisa.instruction import SMovB32
    from rocisa.container import sgpr
    for tc in ('A', 'B', 'MXSA', 'MXSB'):
        m.add(SMovB32(dst=sgpr('LocalWriteBaseAddr'+tc), src=common_lds_offset(writer, tc)))
    return m

def preshuffle_to_registers_applyldslayout_271(kernel, writer):
    writer._mxfp8ExactLdsOffsets={"A":0,"B":16384,"MXSA":4096,"MXSB":0}
    writer._mxfp8ExactBStageStride=16384
    kernel["LdsNumBytes"]=max(kernel["LdsNumBytes"],98304)

def preshuffle_to_registers_applyldslayout_286(kernel, writer):
    writer._mxfp8ExactLdsOffsets = {"A": 0, "B": 0, "MXSA": 40960, "MXSB": 43008}
    writer._mxfp8ExactBStageStride = 8192
    kernel["LdsNumBytes"] = max(kernel["LdsNumBytes"], 49152)

def preshuffle_to_registers_emit_lr_257():
    return []

def preshuffle_to_registers_emit_lr_inc_565():
    return []

def preshuffle_to_registers_emit_gr_432(placement, self):
    from tensilelite.Components.Subtile.mxopt.preshuffle_to_registers import preshuffle_to_registers_emit_register_read
    return preshuffle_to_registers_emit_register_read(self.writer,self.kernel,placement,self._mxfp8FixedTile)

def preshuffle_to_registers_emit_mfma_192(self, subIterK):
    from tensilelite.Components.Subtile.Kernel import RegisterTileInfo
    aTile=RegisterTileInfo(self.writer.vgprPool)
    for r in range(8):
        aTile.append(self.writer._mxfp8WeightRegs+self._mxfp8FixedTile*16+subIterK*8+r)
    return aTile

def preshuffle_to_registers_emit_gr_444(placement, self):
    stage = None
    fixed=getattr(self,'_mxfp8FixedTile',None)
    if fixed is not None:
        stage=fixed+placement.mtIteration+(1 if mxopt.enabled(self.kernel, "activation-lookahead") else 0)
    elif getattr(self,'_mxfp8AcceptedPreloop',False):
        stage=placement.mtIteration
    seed=getattr(self,'_mxfp8BSeedStage',None)
    if seed is not None:stage=seed
    return stage

def preshuffle_to_registers_mainloop_1776(writer):
    writer.vgprPool.checkIn(writer._mxfp8WeightRegs)
    writer.vgprPool.checkIn(writer._mxfp8WindowAddress)

def preshuffle_to_registers_emitearlyweights_12(kernel, rawWg, writer):
    from tensilelite.Components.Subtile.mxopt.preshuffle_to_registers import preshuffle_to_registers_emit_early_registers
    return preshuffle_to_registers_emit_early_registers(writer,kernel,rawWg)

def preshuffle_to_registers_emitpreloopphase_7645(exact, kernel, self, writer):
    from tensilelite.Components.Subtile.LogicalScheduler import EmittedModule
    group=exact[0][0]
    frontier=next(i for i,em in enumerate(group) if em.opType=='wait_gr')
    group.insert(frontier, EmittedModule(
        moduleId=max(em.moduleId for em in group)+1,
        instructions=list(mxopt.activation_lookahead.activation_lookahead_emit_seed(self, writer,kernel,record=True).flatitems())))

def preshuffle_to_registers_address(writer,module,v):
    twoWave=(writer.states.kernel.get("MxDescriptorM",4096)==8192 or writer.states.kernel.get("MxDescriptorN",32)==128)
    module.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr('Serial')))
    module.add(VLShiftRightB32(dst=vgpr(v+1),shiftHex=4,src=vgpr(v)))
    module.add(VAndB32(dst=vgpr(v),src0=15,src1=vgpr(v)))
    module.add(VLShiftLeftB32(dst=vgpr(v),shiftHex=4,src=vgpr(v)))
    module.add(VLShiftLeftB32(dst=vgpr(v+1),shiftHex=8,src=vgpr(v+1)))
    module.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(v+1)))
    if twoWave:
        from rocisa.instruction import VMulU32U24
        module.add(VLShiftRightB32(dst=vgpr(v+1),shiftHex=6,src=vgpr('Serial')))
        module.add(VMulU32U24(dst=vgpr(v+1),src0=20480,src1=vgpr(v+1)))
        module.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(v+1)))


def preshuffle_to_registers_emit_early_registers(writer,kernel,rawWg):
    module=Module('Mxfp8 early register weight tiles')
    writer._mxfp8PreloadedRequests=[]
    with writer.allocTmpSgpr(6,alignment=4,tag='mxfp8RegisterResource') as st:
        srd,tmp=st.idx,st.idx+4
        module.add(SMulI32(dst=sgpr(tmp),src0=sgpr(rawWg),src1=kernel["MacroTile0"]*1280))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(writer.sgprs['AddressA']),src1=sgpr(tmp)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(writer.sgprs['AddressA']+1),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=kernel["MacroTile0"]*1280))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
        v=writer._mxfp8WindowAddress
        preshuffle_to_registers_address(writer,module,v)
        for t in range((3 if kernel.get("MxDescriptorN",32)==128 and mxopt.enabled(kernel, "prefetch-lookahead") else 2) if mxopt.enabled(kernel, "entry-fill") else common_early_weight_count(kernel)):
            if t == 2 and mxopt.enabled(kernel, 'prefetch-lookahead') and (kernel.get('MxDescriptorN', 32) == 32): mxopt.prefetch_lookahead.prefetch_lookahead_emitearlyregisters_41(module)
            for i in range(4):
                module.add(BufferLoadB128(dst=vgpr(writer._mxfp8WeightRegs+t*16+i*4,4),vaddr=vgpr(v),saddr=sgpr(srd,4),soffset=0,mubuf=MUBUFModifiers(offen=True,nt=True,offset12=i*1024)))
                writer._mxfp8PreloadedRequests.append(('A',t,i//2))
            module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=4096))
            module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
    module.add(SMovB32(dst=sgpr('Mxfp8EarlyA'),src=1))
    return module

def preshuffle_to_registers_emit_register_read(writer,kernel,placement,fixed):
    t=fixed+placement.mtIteration
    if t<common_early_weight_count(kernel) or t>=5:return []
    module=Module('Mxfp8 native spread register weight read')
    v=writer._mxfp8WindowAddress
    h=placement.tiles.subIterK_start
    # The exact owner can issue the whole register tile at its first native
    # spread placement. Its second placement then has no remaining request.
    if h:return []
    for i in range(4):
        module.add(BufferLoadB128(dst=vgpr(writer._mxfp8WeightRegs+t*16+i*4,4),vaddr=vgpr(v),saddr=sgpr('SrdA',4),soffset=0,mubuf=MUBUFModifiers(offen=True,nt=True,offset12=i*1024)))
    return list(module.flatitems())

def preshuffle_to_registers_emit_remaining_entry_registers(writer,kernel,tile,srd,initialize=False,record=True):
    """Fill a native register tile between initial activation request groups."""
    module=Module('native interleaved entry register weights')
    tmp=srd+4
    if tile==2 or initialize:
        if kernel.get('MxDescriptorN',32)==128 and tile<4 and not initialize:
            from tensilelite.Components.Subtile.mxopt.specialized_prologue import specialized_prologue_map_n128
            with writer.allocTmpSgpr(1,tag='mxfp8WindowTokenMap') as mapTmp:
                specialized_prologue_map_n128(writer,kernel,module,writer._mxfp8EntrySavedWg,tmp,mapTmp.idx)
            module.add(SMulI32(dst=sgpr(tmp),src0=sgpr(tmp),src1=kernel["MacroTile0"]*1280))
        else:module.add(SMulI32(dst=sgpr(tmp),src0=sgpr(writer._mxfp8EntrySavedWg),src1=kernel["MacroTile0"]*1280))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(writer.sgprs['AddressA']),src1=sgpr(tmp)))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(writer.sgprs['AddressA']+1),src1=0))
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=tile*4096))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
        module.add(SMovB32(dst=sgpr(srd+2),src=kernel["MacroTile0"]*1280))
        module.add(SMovB32(dst=sgpr(srd+3),src='Srd127_96'))
    else:
        module.add(SAddU32(dst=sgpr(srd),src0=sgpr(srd),src1=4096))
        module.add(SAddCU32(dst=sgpr(srd+1),src0=sgpr(srd+1),src1=0))
    for i in range(4):
        inst=BufferLoadB128(dst=vgpr(writer._mxfp8WeightRegs+tile*16+i*4,4),vaddr=vgpr(writer._mxfp8WindowAddress),saddr=sgpr(srd,4),soffset=0,mubuf=MUBUFModifiers(offen=True,nt=True,offset12=i*1024))
        module.add(inst)
        if record:writer._mxfp8PreloadedRequests.append(('A',tile,i//2))
        else:writer._mxfp8Requests[id(inst)]=(inst,('A',tile,i//2))
    return module


from .common import common_lds_offset

from .common import common_early_weight_count

def preshuffle_to_registers_skip_preloop_lr(self, em, acceptedPreloop):
    from rocisa.code import Label
    from rocisa.container import sgpr
    from rocisa.instruction import SCmpEQU32, SCBranchSCC1
    if acceptedPreloop:
        em.instructions=[]
        return True
    skip=Label(self.writer.labels.getNameInc('Mxfp8RegisterAReady'),'')
    em.instructions=[SCmpEQU32(src0=sgpr('Mxfp8EarlyA'),src1=1),SCBranchSCC1(labelName=skip.getLabelName()),*em.instructions,skip]
    return False
