# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native lds-ring emission hooks."""
from rocisa.code import Label
from rocisa.instruction import SBranch

from rocisa.instruction import SAddU32, SLShiftLeftB32, SNop, VMulLOU32, VReadfirstlaneB32
from tensilelite.Components.Subtile import mxopt
from rocisa.instruction import VBfeU32, VLShiftLeftAddU32, VLShiftLeftOrB32, VXorB32, VMulU32U24, VMovB32
from rocisa.code import Module
from rocisa.container import sgpr, vgpr
from rocisa.instruction import SMovB32, VAndB32, VAddU32, VLShiftLeftB32, VLShiftRightB32, BufferLoadB128, SWaitCnt
from .common import common_lds_offset


def lds_ring_create_preloop_labels(self):
    from tensilelite.KernelWriter import Label
    self._mxfp8ExactPreloopLabel = Label(self.labels.getNameInc('Mxfp8ExactPreloop'),'')
    self._mxfp8FixedFallbackLabel = Label(self.labels.getNameInc('Mxfp8FixedFiveFallback'),'')
    ready = self._mxfp8ExactPreloopLabel
    return ready

def lds_ring_build_entry_addresses(kernel, mxfp8GeneratedAtoms, self):
    from tensilelite.Components.Subtile.mxopt.lds_ring import lds_ring_global_addresses, lds_ring_local_addresses, lds_ring_scale_global_addresses, lds_ring_local_write_addresses, lds_ring_scale_local_addresses
    assert len(mxfp8GeneratedAtoms)==4
    atoms = [lds_ring_local_write_addresses(self,kernel),lds_ring_global_addresses(self,kernel),lds_ring_scale_global_addresses(self,kernel),lds_ring_local_addresses(self,kernel),lds_ring_scale_local_addresses(self,kernel)]
    return atoms

def lds_ring_initialize_request_tracking(self):
    self._mxfp8Requests, self._mxfp8WaitTargets = {}, {}

def lds_ring_reserve_five_lds_stages(ldsNumBytes, state):
    ldsNumBytes = max(ldsNumBytes, mxopt.common.common_k_stages(state) * state["LdsOffsetA_Blk"])
    return ldsNumBytes

def lds_ring_reject_missing_unroll(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state, printRejectionReason, "lds-ring requires native k-loop-unroll4")
    return True

def lds_ring_require_unit_alpha(fields):
    fields.append(('Alpha',0x3f800000))

def lds_ring_set_fixed_k_counters(module, kernel):
    module.add(SMovB32(dst=sgpr('LoopCounterL'),src=mxopt.common.common_k_stages(kernel)))
    module.add(SMovB32(dst=sgpr('OrigLoopCounter'),src=mxopt.common.common_k_stages(kernel)))

def lds_ring_reserve_stage_layout(kernel, layout, writer):
    if mxopt.common.common_has_n128_output(kernel):
      if mxopt.enabled(
          kernel,
          'preshuffle-to-registers',
      ): mxopt.preshuffle_to_registers.preshuffle_to_registers_place_n128_weight_tiles(
              kernel,
              writer,
          )
      elif mxopt.enabled(kernel, 'scale-preload'): mxopt.scale_preload.scale_preload_place_n128_stage_layout(
              kernel,
              writer,
          )
      else:
        kernel["LdsNumBytes"]=max(kernel["LdsNumBytes"],5*int(layout.totalSize))
        if mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
            mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_place_n128_scale_panel(
                kernel,
                layout,
                writer,
            )
    elif mxopt.enabled(
        kernel,
        'preshuffle-to-registers',
    ): mxopt.preshuffle_to_registers.preshuffle_to_registers_place_n32_weight_tiles(
            kernel,
            writer,
        )
    else:
      kernel["LdsNumBytes"] = max(kernel["LdsNumBytes"], mxopt.common.common_k_stages(kernel) * int(layout.totalSize))
      if (mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales')
          and mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_place_m8192_scale_panels_applies(kernel)
      ):
          mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_place_m8192_scale_panels(
              kernel,
              layout,
              writer,
          )

def lds_ring_discard_overwrite_barriers(byId, em):
    prior=byId.get(em.before)
    if prior is None or prior.opType!='wait_gr':
        # Each whole-K stage is disjoint: a read-before-overwrite
        # rendezvous cannot protect a future write to this stage.
        em.instructions=[]

def lds_ring_track_stage_requests(byId, em, ki, self):
    from tensilelite.Components.Subtile.InstructionEmitter import SWaitCnt
    fixed=getattr(self,'_mxfp8FixedTile',None)
    preloop=getattr(self,'_mxfp8Preloop',False)
    if em.opType=='gr' and (preloop or fixed is not None):
        role=em.source.tensor
        tile=em.source.mtIteration+(0 if preloop else fixed)
        half=0 if role in ('SA','SB') else em.source.tiles.subIterK_start
        for inst in em.instructions:
            if isinstance(inst,BufferLoadB128):
                self.writer._mxfp8Requests[id(inst)]=(inst,(role,tile,half))
    if fixed is not None and (em.opType=='wait_gr' and ki==0
            or em.opType=='sync' and byId.get(em.before) is not None
            and byId[em.before].opType=='wait_gr' and ki==0):
        # The preceding full-tile frontier already admitted
        # both halves of this disjoint LDS stage.
        em.instructions=[]
    if em.opType=='wait_gr' and (preloop or fixed is not None):
        target=(0,1) if preloop else (fixed+1,1)
        for inst in em.instructions:
            if isinstance(inst,SWaitCnt):
                self.writer._mxfp8WaitTargets[id(inst)]=(inst,target)

def lds_ring_copy_ngll_request_ids(emitted_3d, initEmitted, writer):
    from tensilelite.Components.Subtile.mxopt.common import common_copy_requests
    common_copy_requests(writer,emitted_3d,initEmitted)

def lds_ring_copy_nll_request_ids(emitted_3d, fusedEmitted, writer):
    from tensilelite.Components.Subtile.mxopt.common import common_copy_requests
    common_copy_requests(writer,emitted_3d,fusedEmitted)

def lds_ring_defer_stage_frontier(em_list, scheduled):
    from tensilelite.Components.Subtile.mxopt.lds_ring import lds_ring_defer_whole_k_frontier
    scheduled=lds_ring_defer_whole_k_frontier(scheduled,em_list)
    return scheduled

def lds_ring_recount_loop_waits(label, module, writer):
    from tensilelite.Components.Subtile.mxopt.lds_ring import lds_ring_recount_whole_k_waits
    if label=='MXFP8_ACCEPTED_PRELOOP':writer._mxfp8Issued=[]
    module=lds_ring_recount_whole_k_waits(writer,module)
    return module

def lds_ring_restore_accepted_frontier(writer):
    writer._mxfp8Issued=list(writer._mxfp8AcceptedIssued)

def lds_ring_branch_to_generic_loop(done, module, writer):
    module.add(SBranch(labelName=writer._mxfp8FixedFallbackLabel.getLabelName()))
    module.add(done)

def lds_ring_populate_fixed_k_stages(emitter, self):
    from tensilelite.Components.Subtile.LogicalScheduler import copy
    stages=mxopt.common.common_k_stages(emitter.kernel)
    self._mxfp8EarlyMain = []
    for t in range(stages-2):
        emitter._mxfp8FixedTile = t
        em_copy = copy.deepcopy(self._emitted)
        emitter.populate(em_copy,unroll_iter=t % self.unroll_factor)
        self._mxfp8EarlyMain.append(em_copy)
    emitter._mxfp8FixedTile = stages-2
    em_copy = copy.deepcopy(self._ngll_emitted)
    emitter.populate(em_copy,unroll_iter=(stages-2) % self.unroll_factor)
    self._mxfp8RingNgll[(stages-2) % self.unroll_factor] = em_copy
    emitter._mxfp8FixedTile = stages-1
    em_copy = copy.deepcopy(self._nll_emitted)
    emitter.populate(em_copy,unroll_iter=(stages-1) % self.unroll_factor)
    self._mxfp8RingNll[(stages-1) % self.unroll_factor] = em_copy
    emitter._mxfp8FixedTile = None

def lds_ring_populate_ring_schedules(emitter, kernel, self):
    from tensilelite.Components.Subtile.LogicalScheduler import copy
    self._mxfp8RingMain, self._mxfp8RingNgll, self._mxfp8RingNll = [], [], []
    emitter._mxfp8WholeK = True
    for ui in range(self.unroll_factor):
        for source, target in ((self._emitted, self._mxfp8RingMain),
                               (self._ngll_emitted, self._mxfp8RingNgll),
                               (self._nll_emitted, self._mxfp8RingNll)):
            em_copy = copy.deepcopy(source)
            emitter.populate(em_copy, unroll_iter=ui)
            target.append(em_copy)
    if mxopt.enabled(kernel, 'lds-ring'):
        mxopt.lds_ring.lds_ring_populate_fixed_k_stages(emitter, self)
    emitter._mxfp8WholeK = False

def lds_ring_dispatch_ring_preloop(kernel, module, self, writer):
    from tensilelite.Components.Subtile.LogicalScheduler import copy
    ordinary=Label(writer.labels.getNameInc('Mxfp8OrdinaryPreloop'),'')
    done=Label(writer.labels.getNameInc('Mxfp8PreloopReady'),'')
    accepted=Module('native entry-dispatched five-tile preloop')
    accepted.add(SBranch(labelName=ordinary.getLabelName()))
    accepted.add(writer._mxfp8ExactPreloopLabel)
    if mxopt.enabled(
        kernel,
        'kernarg-preload-loads',
    ): exact = mxopt.kernarg_preload_loads.kernarg_preload_loads_copy_accepted_preloop(
            self,
            writer,
        )
    else:
        exact=copy.deepcopy(self._preloop_emitted)
        group=exact[0][0]
        drain=next(i for i,em in enumerate(group) if em.opType=='wait_gr')
        prefix=group[:drain]
        other=[em for em in prefix if em.opType not in ('gr','gr_inc')]
        weights=[em for em in prefix if em.opType in ('gr','gr_inc') and em.source.tensor=='A']
        activation=[em for em in prefix if em.opType in ('gr','gr_inc') and em.source.tensor!='A']
        group[:drain]=activation+weights+other
        self._emitter._mxfp8WholeK=True
        self._emitter._mxfp8Preloop=True
        self._emitter.populate(exact,unroll_iter=0)
        self._emitter._mxfp8Preloop=False
        self._emitter._mxfp8WholeK=False
        for partition in exact:
            for group in partition:
                for em in group:
                    if em.opType=='skip':em.instructions=[]
                    if em.moduleId==getattr(self,'_mxfp8FoldModuleId',None):
                        em.instructions=([] if (mxopt.enabled(kernel, "specialized-prologue") and mxopt.variant(
                                kernel,
                                'specialized-prologue',
                            ) != "geometry") else [writer.computePostLoopFusedStore(kernel)])
    if (mxopt.enabled(kernel, 'preshuffle-to-registers')
        and mxopt.preshuffle_to_registers.preshuffle_to_registers_insert_activation_seed_applies(kernel)
    ):
        mxopt.preshuffle_to_registers.preshuffle_to_registers_insert_activation_seed(exact, kernel, self, writer)
    accepted.add(self._emitLoop(writer,kernel,'MXFP8_ACCEPTED_PRELOOP',exact,schedule=False))
    if mxopt.enabled(kernel, 'kernarg-preload-loads'):
        mxopt.kernarg_preload_loads.kernarg_preload_loads_save_accepted_request_frontier(writer)
    accepted.add(SBranch(labelName=done.getLabelName()))
    accepted.add(ordinary)
    accepted.add(module)
    module=accepted
    return done, module

def lds_ring_recount_whole_k_waits(writer,module):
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

def lds_ring_defer_whole_k_frontier(module,emitted):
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

def lds_ring_global_addresses(writer, kernel, bOnly=False):
    m=Module('native exact five-tile GR geometry')
    bOnly = bOnly or mxopt.enabled(kernel, "preshuffle-to-registers")
    v=writer.vgprPool.checkOut(7,tag='mxfp8ExactGRGeometry')
    lane,col,bit,row,wave,rot,base=range(v,v+7)
    m.add(VAndB32(dst=vgpr(lane),src0=63,src1=vgpr('Serial')))
    m.add(VAndB32(dst=vgpr(col),src0=7,src1=vgpr(lane)))
    m.add(VBfeU32(dst=vgpr(bit),src0=vgpr(lane),src1=4,src2=1))
    m.add(VLShiftLeftB32(dst=vgpr(bit),shiftHex=2,src=vgpr(bit)))
    m.add(VXorB32(dst=vgpr(col),src0=vgpr(col),src1=vgpr(bit)))
    m.add(VLShiftRightB32(dst=vgpr(row),shiftHex=3,src=vgpr(lane)))
    m.add(VLShiftRightB32(dst=vgpr(wave),shiftHex=6,src=vgpr('Serial')))
    if not bOnly:
        ti=writer.states.a.tileInfo
        shuffled=mxopt.enabled(kernel, "AIHPBLAS-5998-preshuffle")
        m.add(VLShiftLeftAddU32(dst=vgpr(base),src0=vgpr(wave),shiftHex=4,src1=vgpr(row)))
        m.add(VMulU32U24(dst=vgpr(base),src0=16 if shuffled else mxopt.common.common_exact_shape_k(kernel),src1=vgpr(base)))
        if shuffled and (mxopt.common.common_uses_two_wave_layout(kernel)):
            m.add(VMulU32U24(dst=vgpr(bit),src0=16*mxopt.common.common_exact_shape_k(kernel)-256,src1=vgpr(wave)))
            m.add(VAddU32(dst=vgpr(base),src0=vgpr(base),src1=vgpr(bit)))
        m.add(VLShiftLeftAddU32(dst=vgpr(ti.sharedVgprGROffset[0]),src0=vgpr(col),shiftHex=8 if shuffled else 4,src1=vgpr(base)))
        if len(ti.sharedVgprGROffset)>1:
            m.add(VAndB32(dst=vgpr(bit),src0=4,src1=vgpr(col)))
            m.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(col)))
            m.add(VAddU32(dst=vgpr(rot),src0=2,src1=vgpr(rot)))
            m.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(rot)))
            m.add(VAddU32(dst=vgpr(rot),src0=vgpr(rot),src1=vgpr(bit)))
            m.add(VAddU32(dst=vgpr(base),src0=128 if shuffled else 8*mxopt.common.common_exact_shape_k(kernel),src1=vgpr(base)))
            m.add(VLShiftLeftAddU32(dst=vgpr(ti.sharedVgprGROffset[1]),src0=vgpr(rot),shiftHex=8 if shuffled else 4,src1=vgpr(base)))
    ti=writer.states.b.tileInfo
    m.add(VAndB32(dst=vgpr(bit),src0=4,src1=vgpr(col)))
    m.add(VAndB32(dst=vgpr(rot),src0=1,src1=vgpr(wave)))
    m.add(VLShiftLeftB32(dst=vgpr(rot),shiftHex=1,src=vgpr(rot)))
    m.add(VAndB32(dst=vgpr(col),src0=3,src1=vgpr(col)))
    m.add(VAddU32(dst=vgpr(col),src0=vgpr(col),src1=vgpr(rot)))
    m.add(VAndB32(dst=vgpr(col),src0=3,src1=vgpr(col)))
    m.add(VAddU32(dst=vgpr(col),src0=vgpr(col),src1=vgpr(bit)))
    m.add(VLShiftLeftAddU32(dst=vgpr(base),src0=vgpr(wave),shiftHex=3,src1=vgpr(row)))
    m.add(VMulU32U24(dst=vgpr(base),src0=mxopt.common.common_exact_shape_k(kernel),src1=vgpr(base)))
    m.add(VLShiftLeftAddU32(dst=vgpr(ti.sharedVgprGROffset[0]),src0=vgpr(col),shiftHex=4,src1=vgpr(base)))
    if len(ti.sharedVgprGROffset)>1:
        m.add(VAndB32(dst=vgpr(bit),src0=4,src1=vgpr(col)))
        m.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(col)))
        m.add(VAddU32(dst=vgpr(rot),src0=2,src1=vgpr(rot)))
        m.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(rot)))
        m.add(VAddU32(dst=vgpr(rot),src0=vgpr(rot),src1=vgpr(bit)))
        m.add(VAddU32(dst=vgpr(base),src0=8*mxopt.common.common_exact_shape_k(kernel),src1=vgpr(base)))
        m.add(VLShiftLeftAddU32(dst=vgpr(ti.sharedVgprGROffset[1]),src0=vgpr(rot),shiftHex=4,src1=vgpr(base)))
    for i,rl in enumerate(ti.localSubtilesRegister):
        assert rl.is_sgpr
        for reg in rl:m.add(SMovB32(dst=sgpr(reg),src=i*16*mxopt.common.common_exact_shape_k(kernel)))
    writer.vgprPool.checkIn(v)
    return m

def lds_ring_local_addresses(writer, kernel):
    m=Module('native exact five-tile LR geometry')
    v=writer.vgprPool.checkOut(6,tag='mxfp8ExactLRGeometry')
    lane,group,bit,base,c0,c1=range(v,v+6)
    m.add(VAndB32(dst=vgpr(lane),src0=15,src1=vgpr('Serial')))
    m.add(VBfeU32(dst=vgpr(group),src0=vgpr('Serial'),src1=4,src2=2))
    m.add(VLShiftRightB32(dst=vgpr(bit),shiftHex=3,src=vgpr(lane)))
    m.add(VLShiftLeftAddU32(dst=vgpr(group),src0=vgpr(bit),shiftHex=1,src1=vgpr(group)))
    m.add(VAndB32(dst=vgpr(group),src0=3,src1=vgpr(group)))
    m.add(VBfeU32(dst=vgpr(bit),src0=vgpr(lane),src1=1,src2=1))
    m.add(VLShiftLeftOrB32(dst=vgpr(c0),src0=vgpr(bit),shiftHex=2,src1=vgpr(group)))
    m.add(VXorB32(dst=vgpr(c1),src0=4,src1=vgpr(c0)))
    m.add(VLShiftLeftB32(dst=vgpr(base),shiftHex=7,src=vgpr(lane)))
    if not mxopt.enabled(kernel, "preshuffle-to-registers"):
        m.add(VLShiftRightB32(dst=vgpr(bit),shiftHex=6,src=vgpr('Serial')))
        m.add(VLShiftLeftAddU32(dst=vgpr(bit),src0=vgpr(bit),shiftHex=11,src1=vgpr(base)))
        if common_lds_offset(writer,'A'):
            m.add(VAddU32(dst=vgpr(bit),src0=common_lds_offset(writer,'A'),src1=vgpr(bit)))
        for i,reg in enumerate(writer.states.a.tileInfo.sharedVgprLROffset):
            m.add(VLShiftLeftAddU32(dst=vgpr(reg),src0=vgpr(c0 if i==0 else c1),shiftHex=4,src1=vgpr(bit)))
    if common_lds_offset(writer, 'B'):
        m.add(VAddU32(dst=vgpr(base),src0=common_lds_offset(writer, 'B'),src1=vgpr(base)))
    for i,reg in enumerate(writer.states.b.tileInfo.sharedVgprLROffset):
        m.add(VLShiftLeftAddU32(dst=vgpr(reg),src0=vgpr(c0 if i==0 else c1),shiftHex=4,src1=vgpr(base)))
    writer.vgprPool.checkIn(v)
    return m

def lds_ring_scale_global_addresses(writer, kernel):
    m=Module('native exact five-tile scale GR geometry')
    if mxopt.enabled(kernel, 'preshuffle-to-registers'):
        return m
    v=writer.vgprPool.checkOut(2,tag='mxfp8ExactScaleGR')
    for ti in (writer.states.mxsa.tileInfo,writer.states.mxsb.tileInfo):
        reg=ti.sharedVgprGROffset[0]
        if ti.tc == 'MXSA' and mxopt.enabled(
            kernel,
            'AIHPBLAS-5999-compact-scales',
        ): mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_set_panel_stride_and_origin(
                m,
                reg,
                kernel,
            )
        else:
            m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=4,src=vgpr('Serial')))
            m.add(VMulU32U24(dst=vgpr(v),src0=mxopt.common.common_exact_shape_k(kernel),src1=vgpr(v)))
            m.add(VAndB32(dst=vgpr(v+1),src0=15,src1=vgpr('Serial')))
            m.add(VLShiftLeftAddU32(dst=vgpr(reg),src0=vgpr(v+1),shiftHex=4,src1=vgpr(v)))
    writer.vgprPool.checkIn(v)
    return m

def lds_ring_local_write_addresses(writer, kernel):
    m=Module('native exact five-tile LDS write bases')
    if mxopt.enabled(kernel, 'preshuffle-to-registers') and kernel['NumThreads'] == 64:
        return mxopt.preshuffle_to_registers.preshuffle_to_registers_initialize_lds_write_bases(m, writer)
    v=writer.vgprPool.checkOut(1,tag='mxfp8ExactLW')
    if mxopt.common.common_has_n128_output(kernel):
        # Keep the wave in its named write-base destination: released argument
        # temporaries may still have pending SMEM writes during entry overlap.
        m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=6,src=vgpr('Serial')))
        m.add(SNop(1,comment='native VALU to readfirstlane spacing'))
        m.add(VReadfirstlaneB32(dst=sgpr('LocalWriteBaseAddrB'),src=vgpr(v)))
        m.add(SLShiftLeftB32(dst=sgpr('LocalWriteBaseAddrA'),src=sgpr('LocalWriteBaseAddrB'),shiftHex=11))
        if common_lds_offset(writer,'A'):
            m.add(SAddU32(dst=sgpr('LocalWriteBaseAddrA'),src0=common_lds_offset(writer,'A'),src1=sgpr('LocalWriteBaseAddrA')))
        m.add(SLShiftLeftB32(dst=sgpr('LocalWriteBaseAddrB'),src=sgpr('LocalWriteBaseAddrB'),shiftHex=10))
        for tc in ('MXSA','MXSB','B'):
            m.add(SAddU32(dst=sgpr('LocalWriteBaseAddr'+tc),src0=common_lds_offset(writer,tc),src1=sgpr('LocalWriteBaseAddrB')))
        writer.vgprPool.checkIn(v)
        return m
    with writer.allocTmpSgpr(1,tag='mxfp8ExactLWWave') as st:
        m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=6,src=vgpr('Serial')))
        m.add(SNop(1,comment='native VALU to readfirstlane spacing'))
        m.add(VReadfirstlaneB32(dst=sgpr(st.idx),src=vgpr(v)))
        m.add(SLShiftLeftB32(dst=sgpr('LocalWriteBaseAddrA'),src=sgpr(st.idx),shiftHex=11))
        if common_lds_offset(writer,'A'):
            m.add(SAddU32(dst=sgpr('LocalWriteBaseAddrA'),src0=common_lds_offset(writer,'A'),src1=sgpr('LocalWriteBaseAddrA')))
        m.add(SLShiftLeftB32(dst=sgpr(st.idx),src=sgpr(st.idx),shiftHex=10))
        for tc,start in [('B',common_lds_offset(writer, 'B')),('MXSA',common_lds_offset(writer, 'MXSA')),('MXSB',common_lds_offset(writer, 'MXSB'))]:
            m.add(SAddU32(dst=sgpr('LocalWriteBaseAddr'+tc),src0=start,src1=sgpr(st.idx)))
    writer.vgprPool.checkIn(v)
    return m

def lds_ring_scale_local_addresses(writer, kernel):
    m=Module('native exact five-tile scale LR geometry')
    v=writer.vgprPool.checkOut(2,tag='mxfp8ExactScaleLR')
    m.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr('Serial')))
    m.add(VLShiftLeftB32(dst=vgpr(v+1),shiftHex=2,src=vgpr(v)))
    ti=writer.states.mxsb.tileInfo
    m.add(VAddU32(dst=vgpr(ti.sharedVgprLROffset[0]),src0=common_lds_offset(writer, 'MXSB'),src1=vgpr(v+1)))
    ti=writer.states.mxsa.tileInfo
    if mxopt.enabled(
        kernel,
        'AIHPBLAS-5999-compact-scales',
    ): mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_convert_panel_lane_offset(
            m,
            v,
        )
    else:
        m.add(VMovB32(dst=vgpr(v),src=vgpr(v+1)))
    m.add(VAddU32(dst=vgpr(ti.sharedVgprLROffset[0]),src0=common_lds_offset(writer, 'MXSA'),src1=vgpr(v)))
    if ti.scalePermSelVgpr is not None and not mxopt.enabled(kernel, "preshuffle-to-registers"):
        if kernel['MacroTile0']==16 and kernel['NumThreads']==64:
            m.add(VAndB32(dst=vgpr(ti.scalePermSelVgpr),src0=1,src1=sgpr('PersistentIterationEnd')))
        else:
            m.add(VLShiftRightB32(dst=vgpr(ti.scalePermSelVgpr),shiftHex=6,src=vgpr('Serial')))
        from tensilelite.Components.Subtile.SubtileScaleEmit import SCALE_PERM_SEL_DELTA,SCALE_PERM_SEL_IDENTITY
        m.add(VMovB32(dst=vgpr(v+1),src=hex(SCALE_PERM_SEL_DELTA)))
        m.add(VMulLOU32(dst=vgpr(ti.scalePermSelVgpr),src0=vgpr(v+1),src1=vgpr(ti.scalePermSelVgpr)))
        m.add(VAddU32(dst=vgpr(ti.scalePermSelVgpr),src0=hex(SCALE_PERM_SEL_IDENTITY),src1=vgpr(ti.scalePermSelVgpr)))
    writer.vgprPool.checkIn(v)
    return m




def lds_ring_validate_dependencies(printRejectionReason, state):
    """Select the reject missing unroll path."""
    return (mxopt.enabled(
        state,
        'lds-ring',
    ) and (not mxopt.enabled(
        state,
        'k-loop-unroll4',
    ))) and mxopt.lds_ring.lds_ring_reject_missing_unroll(
            printRejectionReason,
            state,
        )


def lds_ring_can_discard_overwrite_barriers(self, em):
    """Select the discard overwrite barriers path."""
    return getattr(self, '_mxfp8WholeK', False) and (not getattr(self, '_mxfp8Preloop', False)) and (em.opType == 'sync')


def lds_ring_can_track_stage_requests(self):
    """Select the track stage requests path."""
    return not mxopt.enabled(self.kernel, 'kernarg-preload-loads')


def lds_ring_can_recount_fixed_loop_waits(kernel, label):
    """Select the recount loop waits path."""
    return not mxopt.enabled(
        kernel,
        'kernarg-preload-loads',
    ) and lds_ring_can_recount_loop_waits(label)


def lds_ring_can_restore_accepted_frontier(kernel):
    """Select the restore accepted frontier path."""
    return mxopt.enabled(kernel, 'kernarg-preload-loads')


def lds_ring_can_build_preloop(self, isMxf4SubtilePath):
    """Select the build preloop path."""
    return bool(self._kernel) and (isMxf4SubtilePath(self._kernel) or mxopt.enabled(self._kernel, 'lds-ring'))


def lds_ring_can_defer_stage_frontier(k, label):
    """Select the defer stage frontier path."""
    return label.startswith('MXFP8_FIXED_MAIN') and k == 1


def lds_ring_can_recount_loop_waits(label):
    """Identify the native fixed schedules before kernarg preload hooks."""
    return label == 'MXFP8_ACCEPTED_PRELOOP' or label.startswith('MXFP8_FIXED')
