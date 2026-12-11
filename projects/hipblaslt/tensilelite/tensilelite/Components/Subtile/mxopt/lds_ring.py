# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native lds-ring emission hooks."""
import copy
from rocisa.code import RegSet
from rocisa.instruction import SAddCU32, SSubU32, SCmpEQU32, SCBranchSCC0, SCSelectB32, SBarrier
from rocisa.code import Label
from rocisa.instruction import SBranch, DSLoadB32, SEndpgm

from rocisa.instruction import SAddU32, SLShiftLeftB32, SNop, VMulLOU32, VReadfirstlaneB32
from tensilelite.Components.Subtile import mxopt
from rocisa.instruction import VBfeU32, VLShiftLeftAddU32, VLShiftLeftOrB32, VXorB32, VMulU32U24, VMovB32
from rocisa.code import Module
from rocisa.container import sgpr, vgpr, DSModifiers
from rocisa.instruction import SMovB32, VAndB32, VAddU32, VLShiftLeftB32, VLShiftRightB32, BufferLoadB128, SWaitCnt
from .common import common_lds_offset


from tensilelite.Components.Subtile.mxopt.common import common_copy_requests
from tensilelite.Components.Subtile.LogicalScheduler import MFMATileRange
from tensilelite.Components.Subtile.LogicalScheduler import LRPlacement
from tensilelite.Components.Subtile.SubtileScaleEmit import SCALE_PERM_SEL_DELTA, SCALE_PERM_SEL_IDENTITY

def lds_ring_create_preloop_labels(self):
    self._mxfp8ExactPreloopLabel = Label(self.labels.getNameInc('Mxfp8ExactPreloop'),'')
    self._mxfp8FixedFallbackLabel = Label(self.labels.getNameInc('Mxfp8FixedFiveFallback'),'')
    ready = self._mxfp8ExactPreloopLabel
    return ready

def lds_ring_build_entry_addresses(kernel, mxfp8GeneratedAtoms, self):
    assert len(mxfp8GeneratedAtoms)==4
    atoms = [lds_ring_local_write_addresses(self,kernel),lds_ring_global_addresses(self,kernel),lds_ring_scale_global_addresses(self,kernel),lds_ring_local_addresses(self,kernel),lds_ring_scale_local_addresses(self,kernel)]
    return atoms

def lds_ring_initialize_request_tracking(self):
    self._mxfp8Requests, self._mxfp8WaitTargets = {}, {}

def lds_ring_reserve_five_lds_stages(ldsNumBytes, state):
    if lds_ring_n512_gate(state):
        return max(ldsNumBytes, 3 * state["LdsOffsetA_Blk"])
    if mxopt.variant(state, "lds-ring") == "mt128":
        return max(ldsNumBytes, 163840)
    ldsNumBytes = max(ldsNumBytes, mxopt.common.common_k_stages(state) * state["LdsOffsetA_Blk"])
    return ldsNumBytes

def lds_ring_reject_missing_unroll(printRejectionReason, state):
    # Import cycle: Solution -> mxopt.common -> Solution.
    from tensilelite.SolutionStructs.Solution import reject
    reject(state, printRejectionReason, "lds-ring requires native k-loop-unroll4")
    return True

def lds_ring_require_unit_alpha(fields):
    fields.append(('Alpha',0x3f800000))

def lds_ring_set_fixed_k_counters(module, kernel):
    module.add(SMovB32(dst=sgpr('LoopCounterL'),src=mxopt.common.common_k_stages(kernel)))
    module.add(SMovB32(dst=sgpr('OrigLoopCounter'),src=mxopt.common.common_k_stages(kernel)))

def lds_ring_reserve_stage_layout(kernel, layout, writer):
    if lds_ring_n512_gate(kernel):
        kernel["LdsNumBytes"] = max(kernel["LdsNumBytes"], 159744 if mxopt.enabled(kernel, "scale-preload") else 3 * int(layout.totalSize))
        return
    if lds_ring_mt128_gate(kernel):
        kernel["LdsNumBytes"] = max(kernel["LdsNumBytes"], 163840)
        return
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
    common_copy_requests(writer,emitted_3d,initEmitted)

def lds_ring_copy_nll_request_ids(emitted_3d, fusedEmitted, writer):
    common_copy_requests(writer,emitted_3d,fusedEmitted)

def lds_ring_defer_stage_frontier(em_list, scheduled):
    scheduled=lds_ring_defer_whole_k_frontier(scheduled,em_list)
    return scheduled

def lds_ring_recount_loop_waits(label, module, writer):
    if label=='MXFP8_ACCEPTED_PRELOOP':writer._mxfp8Issued=[]
    module=lds_ring_recount_whole_k_waits(writer,module)
    return module

def lds_ring_restore_accepted_frontier(writer):
    writer._mxfp8Issued=list(writer._mxfp8AcceptedIssued)

def lds_ring_branch_to_generic_loop(done, module, writer):
    if done is None:
        return
    module.add(SBranch(labelName=writer._mxfp8FixedFallbackLabel.getLabelName()))
    module.add(done)

def lds_ring_populate_fixed_k_stages(emitter, self):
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
    if lds_ring_mt128_gate(kernel) or lds_ring_n512_gate(kernel):
        self._emitter = emitter
        return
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
    if lds_ring_mt128_gate(kernel) or lds_ring_n512_gate(kernel):
        return None, module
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
        m.add(VMovB32(dst=vgpr(v+1),src=hex(SCALE_PERM_SEL_DELTA)))
        m.add(VMulLOU32(dst=vgpr(ti.scalePermSelVgpr),src0=vgpr(v+1),src1=vgpr(ti.scalePermSelVgpr)))
        m.add(VAddU32(dst=vgpr(ti.scalePermSelVgpr),src0=hex(SCALE_PERM_SEL_IDENTITY),src1=vgpr(ti.scalePermSelVgpr)))
    writer.vgprPool.checkIn(v)
    return m




def lds_ring_validate_dependencies(printRejectionReason, state):
    if lds_ring_n512_gate(state) or mxopt.variant(state, "lds-ring") == "mt128":
        return False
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


def lds_ring_can_build_preloop(self):
    """Select the build preloop path."""
    return bool(self._kernel)


def lds_ring_can_defer_stage_frontier(k, label):
    """Select the defer stage frontier path."""
    return label.startswith('MXFP8_FIXED_MAIN') and k == 1


def lds_ring_can_recount_loop_waits(label):
    """Identify the native fixed schedules before kernarg preload hooks."""
    return label == 'MXFP8_ACCEPTED_PRELOOP' or label.startswith('MXFP8_FIXED')




def lds_ring_mt128_gate(kernel):
    return (tuple(kernel['ISA']) == (9,5,0)
        and mxopt.common.common_has_mt128_n32_tile(kernel)
        and kernel['DepthU'] == 256
        and kernel['PrefetchGlobalRead'] == 2
        and kernel['PrefetchLocalRead'] == 1 and kernel['LocalSplitU'] == 1
        and kernel['UseSubtileImpl'] and kernel['SourceSwap'] is False
        and mxopt.common.common_has_m25600_n32_output(kernel)
        and mxopt.variant(kernel, 'lds-ring') == 'mt128')


def lds_ring_mt128_advance(module, register, stride, limit, origin):
    module.add(SAddU32(dst=sgpr(register),src0=sgpr(register),src1=stride))
    module.add(SCmpEQU32(src0=sgpr(register),src1=limit))
    module.add(SCSelectB32(dst=sgpr(register),src0=origin,src1=sgpr(register)))


def lds_ring_mt128_native_gr(scheduler, writer, kernel, state):
    """Emit the generator's GR atoms with this stage's named LDS write bases."""
    lds_ring_tiles = dict(A=MFMATileRange(0,2,0,2), B=MFMATileRange(0,2,0,2))
    lds_ring_tc = {'A':'A','B':'B','SA':'MXSA','SB':'MXSB'}
    lds_ring_groups=[]; lds_ring_group=[]; lds_ring_seen=set()
    for lds_ring_op in scheduler._make_gr_all_tensors(0,lds_ring_tiles):
        lds_ring_tensor=lds_ring_op.tensor
        if 'tensor_filter' in state and lds_ring_tensor not in state['tensor_filter']:
            continue
        if lds_ring_tensor == 'B' and state.get('issue_activation_tile', state['issue_tile']) >= 24:
            continue
        if lds_ring_tensor == 'A' and mxopt.enabled(kernel, 'prologue-trim') and state['issue_tile'] < 3:
            continue
        if lds_ring_tensor == 'SA' and mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
            continue
        if lds_ring_tensor == 'A' and mxopt.enabled(kernel, 'prefetch-lookahead') and state['issue_tile'] >= 24:
            continue
        if lds_ring_tensor == 'A' and mxopt.enabled(kernel, 'AIHPBLAS-5998-preshuffle') and 'A' in lds_ring_seen:
            continue
        if lds_ring_tensor == 'SB' and mxopt.enabled(kernel, 'scale-preload'):
            continue
        if lds_ring_tensor == 'SB' and mxopt.enabled(kernel, 'decoupled-weight-waits'):
            lds_ring_groups.append([mxopt.decoupled_weight_waits.decoupled_weight_waits_mt128_scale_read(state)])
            state['requests'].append(('SB', state.get('issue_activation_tile', state['issue_tile'])))
            continue
        lds_ring_channel=lds_ring_tc[lds_ring_tensor]
        lds_ring_base=state['bases'][lds_ring_tensor]
        lds_ring_original=writer.sgprs['LocalWriteBaseAddr'+lds_ring_channel]
        lds_ring_offset=state['writeA'] if lds_ring_tensor=='A' else state['writeB']
        if lds_ring_tensor not in lds_ring_seen:
            lds_ring_seen.add(lds_ring_tensor)
            if lds_ring_tensor == 'A' and mxopt.enabled(kernel, 'preshuffle-to-registers'):
                pass  # Direct register weights do not consume an LDS write base.
            elif lds_ring_tensor == 'B' and state.get('fold_activation_lr', False):
                stage = state['activation_origin'] + state.get('issue_activation_tile',state['issue_tile'])%state['activation_stages']*state['activation_stride']
                lds_ring_group.append(SAddU32(dst=sgpr(lds_ring_base),src0=sgpr(lds_ring_original),src1=stage-writer.ldsStartOffsetB))
            else:
                lds_ring_group.append(SAddU32(dst=sgpr(lds_ring_base),src0=sgpr(lds_ring_original),src1=sgpr(lds_ring_offset)))
                if lds_ring_tensor!='A':
                    lds_ring_group.append(SSubU32(dst=sgpr(lds_ring_base),src0=sgpr(lds_ring_base),src1=writer.ldsStartOffsetB))
            lds_ring_group.append(RegSet('s','sgprLocalWriteBaseAddr'+lds_ring_channel,lds_ring_base))
        if lds_ring_tensor == 'A' and mxopt.enabled(kernel, 'AIHPBLAS-5998-preshuffle'):
            if mxopt.enabled(kernel, 'preshuffle-to-registers'):
                groups = mxopt.preshuffle_to_registers.preshuffle_to_registers_mt128_gr(state)
            else:
                groups = mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_mt128_gr(lds_ring_base, state)
            groups[0] = lds_ring_group + groups[0]
            state['requests'].extend([('A', state['issue_tile'])]*8)
            lds_ring_groups.extend(groups)
            lds_ring_group = []
            continue
        for lds_ring_inst in scheduler._emitter.emit_gr(lds_ring_op):
            lds_ring_group.append(lds_ring_inst)
            if isinstance(lds_ring_inst,BufferLoadB128):
                state['requests'].append((lds_ring_tensor, state.get('issue_activation_tile', state['issue_tile'])))
                lds_ring_groups.append(lds_ring_group);lds_ring_group=[]
    for lds_ring_tensor,lds_ring_channel in lds_ring_tc.items():
        lds_ring_group.append(RegSet('s','sgprLocalWriteBaseAddr'+lds_ring_channel,writer.sgprs['LocalWriteBaseAddr'+lds_ring_channel]))
    if lds_ring_group and lds_ring_groups:lds_ring_groups[-1].extend(lds_ring_group)
    return lds_ring_groups


def lds_ring_mt128_native_lr(scheduler, writer, kernel, state):
    """Reuse native LR maps and leases; add the independent ring origins."""
    lds_ring_module=Module('lds_ring_mt128_native_lr')
    lds_ring_emit=scheduler._emitter
    if mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
        mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_mt128_read(lds_ring_module, state)
    if mxopt.enabled(kernel, 'scale-preload'):
        mxopt.scale_preload.scale_preload_mt128_read(lds_ring_module, state)
    for lds_ring_tensor in ('SA','SB','A','B'):
        if lds_ring_tensor == 'SB' and mxopt.enabled(kernel, 'decoupled-weight-waits'):
            continue
        if lds_ring_tensor == 'SA' and mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
            continue
        if lds_ring_tensor == 'A' and mxopt.enabled(kernel, 'preshuffle-to-registers'):
            continue
        lds_ring_ti=lds_ring_emit.tileInfoMap[lds_ring_tensor]
        lds_ring_saved=list(lds_ring_ti.sharedVgprLROffset)
        lds_ring_delta=state['readA'] if lds_ring_tensor=='A' else state['readB']
        fold_activation = lds_ring_tensor == 'B' and state.get('fold_activation_lr', False)
        for lds_ring_i,lds_ring_reg in enumerate(lds_ring_saved):
            lds_ring_tmp=state['lr'][lds_ring_tensor][lds_ring_i]
            if fold_activation:
                # The base is invariant; fixed tile stages are DS immediates.
                if state['current_tile'] == 0:
                    lds_ring_module.add(VAddU32(dst=vgpr(lds_ring_tmp),src0=-writer.ldsStartOffsetB,src1=vgpr(lds_ring_reg)))
                continue
            lds_ring_module.add(VAddU32(dst=vgpr(lds_ring_tmp),src0=sgpr(lds_ring_delta),src1=vgpr(lds_ring_reg)))
            if lds_ring_tensor!='A':
                lds_ring_module.add(VAddU32(dst=vgpr(lds_ring_tmp),src0=-writer.ldsStartOffsetB,src1=vgpr(lds_ring_tmp)))
        lds_ring_ti.sharedVgprLROffset[:]=state['lr'][lds_ring_tensor]
        try:
            for lds_ring_k in ((0,) if lds_ring_tensor in ('SA','SB') else (0,1)):
                lds_ring_p=LRPlacement(tensor=lds_ring_tensor,mtIteration=0,tiles=MFMATileRange(lds_ring_k,lds_ring_k+1,0,2),subIterK_slot=lds_ring_k,partition=0)
                lds_ring_mfma=scheduler._partitions[0][lds_ring_k].mfma
                lds_ring_p.vgpr_tile_map=copy.deepcopy(lds_ring_mfma.vgpr_tile_maps[lds_ring_tensor])
                if fold_activation:
                    lds_ring_ti._mxoptMt128LdsReadOffset = state['current_tile']%state['activation_stages']*state['activation_stride']
                try:
                    for lds_ring_inst in lds_ring_emit.emit_lr(lds_ring_p,0):
                        lds_ring_module.add(lds_ring_inst)
                finally:
                    lds_ring_ti._mxoptMt128LdsReadOffset = 0
        finally:lds_ring_ti.sharedVgprLROffset[:]=lds_ring_saved
    lds_ring_items=list(lds_ring_module.items())
    lds_ring_address=[i for i in lds_ring_items if not type(i).__name__.startswith('DSLoad')]
    lds_ring_reads=[i for i in lds_ring_items if type(i).__name__.startswith('DSLoad')]
    if mxopt.enabled(kernel, 'preshuffle-to-registers'):
        return lds_ring_module
    assert len(lds_ring_reads)==18,len(lds_ring_reads)
    lds_ring_ordered=Module('lds_ring_mt128_native_lr')
    for lds_ring_inst in lds_ring_address+lds_ring_reads[:2]+lds_ring_reads[2:6]+lds_ring_reads[10:14]+lds_ring_reads[6:10]+lds_ring_reads[14:18]:lds_ring_ordered.add(lds_ring_inst)
    return lds_ring_ordered


def lds_ring_mt128_native_mfmas(scheduler):
    return [list(scheduler._emitter.emit_mfma(scheduler._partitions[0][lds_ring_k].mfma,0)) for lds_ring_k in (0,1)]


def lds_ring_mt128_refill_advance(writer, module, state):
    for lds_ring_tensor in ('A','B','MXSA','MXSB'):
        if lds_ring_tensor == 'MXSA' and mxopt.enabled(writer.states.kernel, 'AIHPBLAS-5999-compact-scales'):
            continue
        if lds_ring_tensor == 'MXSB' and mxopt.enabled(writer.states.kernel, 'scale-preload'):
            continue
        lds_ring_srd='Srd'+lds_ring_tensor
        module.add(SAddU32(dst=sgpr(lds_ring_srd),src0=sgpr(lds_ring_srd),src1=4096 if lds_ring_tensor == 'A' and mxopt.enabled(writer.states.kernel, 'AIHPBLAS-5998-preshuffle') else 256))
        module.add(SAddCU32(dst=sgpr(lds_ring_srd+'+1'),src0=sgpr(lds_ring_srd+'+1'),src1=0))
    if not state.get('unrolled',False):
        lds_ring_mt128_advance(module,state['writeA'],32768,98304,0)
        lds_ring_mt128_advance(module,state['writeB'],state.get('activation_stride',16384),state.get('activation_origin',98304)+state.get('activation_stages',4)*state.get('activation_stride',16384),state.get('activation_origin',98304))


def lds_ring_mt128_body(scheduler,writer,kernel,state,refill,pending):
    if mxopt.enabled(kernel, 'copy-issue-order'):
        return mxopt.copy_issue_order.copy_issue_order_mt128_body(scheduler,writer,kernel,state,refill)
    lds_ring_module=Module('lds_ring_mt128_rolled_body')
    if mxopt.enabled(kernel, 'prefetch-lookahead'):
        pending = lds_ring_mt128_frontier(state, ('B',) if mxopt.enabled(kernel, 'decoupled-weight-waits') else ('A', 'B', 'SA', 'SB'))
    lds_ring_module.add(SWaitCnt(vlcnt=pending))
    lds_ring_module.add(SBarrier(comment='lds-ring activation and weights ready across waves'))
    lds_ring_module.add(lds_ring_mt128_native_lr(scheduler,writer,kernel,state))
    if mxopt.enabled(kernel, 'decoupled-weight-waits'):
        mxopt.decoupled_weight_waits.decoupled_weight_waits_mt128_operand_wait(lds_ring_module, state)
    lds_ring_groups=lds_ring_mt128_native_gr(scheduler,writer,kernel,state) if refill else []
    lds_ring_mfmas=(
            mxopt.preshuffle_to_registers.preshuffle_to_registers_mt128_mfmas(scheduler, state)
            if mxopt.enabled(kernel, 'preshuffle-to-registers')
            else lds_ring_mt128_native_mfmas(scheduler))
    # Native MFMA slot order, original request order, split over eight slots.
    # GR groups retain their semantic issue-history entries for exact waits.
    for lds_ring_half in (0,1):
        lds_ring_module.add(SWaitCnt(dscnt=(4 if mxopt.enabled(kernel, 'preshuffle-to-registers') else 8) if lds_ring_half==0 else 0))
        if lds_ring_half == 0 and mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
            mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_mt128_extract(lds_ring_module, state)
        for lds_ring_i,lds_ring_mfma in enumerate(lds_ring_mfmas[lds_ring_half]):
            lds_ring_n=(2,1,2,1,2,1,2,1)[lds_ring_half*4+lds_ring_i] if refill else 0
            for _ in range(min(lds_ring_n, len(lds_ring_groups))):
                for lds_ring_inst in lds_ring_groups.pop(0):lds_ring_module.add(lds_ring_inst)
            lds_ring_module.add(lds_ring_mfma)
    if refill:
        assert not lds_ring_groups
        lds_ring_mt128_refill_advance(writer,lds_ring_module,state)
    if not state.get('unrolled',False):
        lds_ring_mt128_advance(lds_ring_module,state['readA'],32768,98304,0)
        lds_ring_mt128_advance(lds_ring_module,state['readB'],state.get('activation_stride',16384),state.get('activation_origin',98304)+state.get('activation_stages',4)*state.get('activation_stride',16384),state.get('activation_origin',98304))
        lds_ring_module.add(SNop(7));lds_ring_module.add(SNop(7))
    return lds_ring_module


def lds_ring_mt128_emit(scheduler,writer,kernel):
    """Draft fast owner plus untouched native fallback emitted by the caller."""
    previous_owner = getattr(writer, '_mxoptMt128NativeOwner', False)
    writer._mxoptMt128NativeOwner = True
    lds_ring_module=Module('lds_ring_mt128_owner')
    if mxopt.variant(kernel, 'specialized-prologue') == 'mt128':
        lds_ring_module.add(writer._mxoptMt128EntryLabel)
    lds_ring_fallback=Label(writer.labels.getNameInc('lds_ring_mt128_native'), '')
    specialized_ready = None
    if mxopt.variant(kernel, 'specialized-prologue') == 'mt128':
        specialized_ready = mxopt.specialized_prologue.specialized_prologue_mt128_owner_guard(writer, lds_ring_module)
    for lds_ring_name,lds_ring_value in [('SizeI',25600),('SizeJ',32),('SizeL',6144),('LoopCounterL',24)]:
        lds_ring_module.add(SCmpEQU32(src0=sgpr(lds_ring_name),src1=lds_ring_value))
        lds_ring_module.add(SCBranchSCC0(labelName=lds_ring_fallback.getLabelName()))
    if mxopt.enabled(kernel, 'prologue-trim'):
        lds_ring_module.add(SCmpEQU32(src0=sgpr('MxoptEarlyWeights'),src1=1))
        lds_ring_module.add(SCBranchSCC0(labelName=lds_ring_fallback.getLabelName()))
    for atom in getattr(writer, '_deferredPreloopLraModules', []) or []:
        lds_ring_module.add(atom)
    if hasattr(writer, '_plsinFusedFlagEligible') and writer._plsinFusedFlagEligible(kernel):
        lds_ring_module.add(writer.computePostLoopFusedStore(kernel))
    if specialized_ready is not None:
        lds_ring_module.add(specialized_ready)
    lds_ring_s=writer.sgprPool.checkOut(10 if mxopt.enabled(kernel, 'AIHPBLAS-5998-preshuffle') else 9,tag='lds_ring_mt128_stages',preventOverflow=False)
    lds_ring_v=writer.vgprPool.checkOut(13 if mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales') else 9 if mxopt.enabled(kernel, 'AIHPBLAS-5998-preshuffle') else 6,tag='lds_ring_mt128_lr_addresses',preventOverflow=False)
    lds_ring_state=dict(writeA=lds_ring_s,writeB=lds_ring_s+1,readA=lds_ring_s+2,readB=lds_ring_s+3,bases=dict(A=lds_ring_s+4,B=lds_ring_s+5,SA=lds_ring_s+6,SB=lds_ring_s+7),lr=dict(A=[lds_ring_v,lds_ring_v+1],B=[lds_ring_v+2,lds_ring_v+3],SA=[lds_ring_v+4],SB=[lds_ring_v+5]))
    lds_ring_state.update(requests=[('A',tile) for tile in range(3) for _ in range(8)] if mxopt.enabled(kernel, 'prologue-trim') else [], weight_distance=2, shuffle=[lds_ring_v+6, lds_ring_v+7, lds_ring_v+8], second_group=lds_ring_s+9, emitter=scheduler._emitter)
    if mxopt.enabled(kernel, 'activation-lookahead'):
        mxopt.activation_lookahead.activation_lookahead_mt128_config(lds_ring_state)
    if mxopt.enabled(kernel, 'AIHPBLAS-5998-preshuffle'):
        mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_mt128_addresses(lds_ring_module, lds_ring_state)
    if mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
        lds_ring_state['compact'] = [lds_ring_v+9, lds_ring_v+10, lds_ring_v+11, lds_ring_v+12]
        mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_mt128_panel(writer, lds_ring_module, lds_ring_state)
    # Import cycle: kernel writer -> mxopt hooks -> kernel writer.
    from tensilelite.Components.Subtile.Kernel import initVgprTilesToZero
    lds_ring_clear = initVgprTilesToZero(writer, kernel, scheduler._emitter.dtileInfo)
    if mxopt.enabled(kernel, 'epilogue-trim'):
        lds_ring_clear = mxopt.epilogue_trim.epilogue_trim_mt128_accumulator_clear(writer, kernel, lds_ring_clear)
    lds_ring_module.add(lds_ring_clear)
    for lds_ring_name,lds_ring_value in [('writeA',0),('writeB',lds_ring_state.get('activation_origin',98304)),('readA',0),('readB',lds_ring_state.get('activation_origin',98304))]:lds_ring_module.add(SMovB32(dst=sgpr(lds_ring_state[lds_ring_name]),src=lds_ring_value))
    if mxopt.enabled(kernel, 'scale-preload'):
        lds_ring_state['sb_panel_address'] = lds_ring_state['lr']['SB'][0]
        lds_ring_module.add(mxopt.scale_preload.scale_preload_mt128_panel(writer, lds_ring_state['sb_panel_address']))
        lds_ring_state['requests'].extend([('SB_panel',-1)]*6)
    elif mxopt.enabled(kernel, 'decoupled-weight-waits'):
        mxopt.decoupled_weight_waits.decoupled_weight_waits_mt128_allocate(writer, lds_ring_module, lds_ring_state)
    if mxopt.enabled(kernel, 'prefetch-lookahead'):
        mxopt.prefetch_lookahead.prefetch_lookahead_mt128_config(lds_ring_state)
    if mxopt.enabled(kernel, 'preshuffle-to-registers'):
        mxopt.preshuffle_to_registers.preshuffle_to_registers_mt128_allocate(writer, lds_ring_state)
    if mxopt.enabled(kernel, 'k-loop-unroll4'):
        mxopt.k_loop_unroll4.k_loop_unroll4_mt128_seed_config(kernel, lds_ring_state)
    for lds_ring_tile in range(2):
        lds_ring_state['issue_tile'] = lds_ring_tile
        for lds_ring_group in lds_ring_mt128_native_gr(scheduler,writer,kernel,lds_ring_state):
            for lds_ring_inst in lds_ring_group:lds_ring_module.add(lds_ring_inst)
        lds_ring_mt128_refill_advance(writer,lds_ring_module,lds_ring_state)
    if mxopt.enabled(kernel, 'prefetch-lookahead'):
        mxopt.prefetch_lookahead.prefetch_lookahead_mt128_seed(writer, lds_ring_module, lds_ring_state)
    if mxopt.enabled(kernel, 'activation-lookahead'):
        mxopt.activation_lookahead.activation_lookahead_mt128_seed(scheduler,writer,kernel,lds_ring_module,lds_ring_state)
    if mxopt.enabled(kernel, 'k-loop-unroll4'):
        mxopt.k_loop_unroll4.k_loop_unroll4_mt128_main(lds_ring_module, scheduler, writer, kernel, lds_ring_state)
    else:
        lds_ring_loop=Label(writer.labels.getNameInc('lds_ring_mt128_loop'), '')
        lds_ring_module.add(SMovB32(dst=sgpr(lds_ring_s+8),src=22))
        lds_ring_module.add(lds_ring_loop)
        lds_ring_module.add(lds_ring_mt128_body(scheduler,writer,kernel,lds_ring_state,True,12))
        lds_ring_module.add(SSubU32(dst=sgpr(lds_ring_s+8),src0=sgpr(lds_ring_s+8),src1=1))
        lds_ring_module.add(SCmpEQU32(src0=sgpr(lds_ring_s+8),src1=0))
        lds_ring_module.add(SCBranchSCC0(labelName=lds_ring_loop.getLabelName()))
    lds_ring_state['current_tile'] = 22
    lds_ring_module.add(lds_ring_mt128_body(scheduler,writer,kernel,lds_ring_state,False,12))
    if mxopt.enabled(kernel, 'k-loop-unroll4'):
        lds_ring_module.add(SMovB32(dst=sgpr(lds_ring_state['readA']),src=23%3*32768))
        stage = lds_ring_state.get('activation_origin',98304)+23%lds_ring_state.get('activation_stages',4)*lds_ring_state.get('activation_stride',16384)
        lds_ring_module.add(SMovB32(dst=sgpr(lds_ring_state['readB']),src=stage))
    lds_ring_state['current_tile'] = 23
    lds_ring_module.add(SWaitCnt(vlcnt=0))
    lds_ring_module.add(SBarrier())
    lds_ring_module.add(lds_ring_mt128_native_lr(scheduler,writer,kernel,lds_ring_state))
    lds_ring_module.add(SWaitCnt(dscnt=0))
    if mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
        mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_mt128_extract(lds_ring_module, lds_ring_state)
    writer.sgprPool.checkIn(lds_ring_s);writer.vgprPool.checkIn(lds_ring_v)
    lds_ring_events=copy.deepcopy(scheduler._nll_per_unroll[0])
    for lds_ring_partition in lds_ring_events:
        for lds_ring_group in lds_ring_partition:
            for lds_ring_em in lds_ring_group:
                if lds_ring_em.opType!='mfma':lds_ring_em.instructions=[]
    if mxopt.enabled(kernel, 'preshuffle-to-registers'):
        mxopt.preshuffle_to_registers.preshuffle_to_registers_mt128_terminal(scheduler, lds_ring_state, lds_ring_events)
        writer.vgprPool.checkIn(lds_ring_state['weight_lease'])
    if mxopt.enabled(kernel, 'decoupled-weight-waits') and not mxopt.enabled(kernel, 'scale-preload'):
        writer.vgprPool.checkIn(lds_ring_state['sb_lease'])
    lds_ring_plsin=getattr(writer.states,'postLoopStoreInNll',False)
    lds_ring_exit=Label('SkipPostLoopStore' if lds_ring_plsin and writer._plsinCanBypassEndSummation(kernel) else 'SkipToEnd','')
    if mxopt.enabled(kernel, "whole-line-output-store"):
        mxopt.whole_line_output_store.whole_line_output_store_mt128_direct(
            writer, kernel, lds_ring_module, scheduler, lds_ring_state)
    writer._mxoptMt128RetiredTerminal = True
    lds_ring_module.add(scheduler._emitNllMaybeFused(writer,kernel,'lds_ring_mt128_terminal',lds_ring_events,fusedExitLabel=lds_ring_exit if lds_ring_plsin else None,unroll_iter=0))
    writer._mxoptMt128RetiredTerminal = False
    lds_ring_module.add(SBranch(labelName='label_SkipToEnd'))
    lds_ring_module.add(lds_ring_fallback)
    if mxopt.enabled(kernel, 'preshuffle-to-registers'):
        mxopt.preshuffle_to_registers.preshuffle_to_registers_mt128_release_scale_banks(writer, lds_ring_state)
    writer._mxoptMt128NativeOwner = previous_owner
    return lds_ring_module


def lds_ring_mt128_frontier(state, tensors):
    needed = {(tensor, state['current_tile']) for tensor in tensors}
    latest = max(index for index, request in enumerate(state['requests']) if request in needed)
    return len(state['requests'])-latest-1


def lds_ring_n512_gate(kernel):
    return (mxopt.variant(kernel, 'lds-ring') == 'n512'
        and mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_n512_gate(kernel)
        and mxopt.variant(kernel, 'preshuffle-to-registers') == 'n512')


def lds_ring_n512_static_weight_span(kernel):
    # The entry guard proves K/stride 5120 and full 64-row weight panels.
    # Max vaddr+tile advance+16 is exactly 64*5120, including the last panel.
    return (lds_ring_n512_gate(kernel) and mxopt.enabled(kernel,'early-weight-loads'))


def lds_ring_n512_issue(scheduler, writer, module, state, tile, tensors=("A","B","SA","SB")):
    """Native cooperative loads, each into its independently owned ring stage."""
    from tensilelite.Components.Subtile.LogicalScheduler import MFMATileRange
    groups = mxopt.preshuffle_to_registers.preshuffle_to_registers_n512_ring_issue(state, tile) if 'A' in tensors else []
    if mxopt.enabled(writer.states.kernel, 'early-weight-loads') and tile<2:groups=[]
    tags = {id(i): 'A' for g in groups for i in g if isinstance(i,BufferLoadB128)}
    channels = dict(B='B',SA='MXSA',SB='MXSB')
    for op in scheduler._make_gr_all_tensors(0,dict(A=MFMATileRange(0,2,0,1),B=MFMATileRange(0,2,0,3))):
        if op.tensor == 'A' or op.tensor not in tensors:continue
        if op.tensor == 'B' and mxopt.enabled(writer.states.kernel, 'wide-row-activation-copies'):
            wide = mxopt.wide_row_activation_copies.wide_row_activation_copies_n512_issue(writer,state,tile)
            tags.update({id(i): 'B' for g in wide for i in g if isinstance(i,BufferLoadB128)})
            groups.extend(wide)
            continue
        if mxopt.enabled(writer.states.kernel, 'scale-preload') and op.tensor in ('SA','SB'):continue
        channel = channels[op.tensor]
        original = writer.sgprs['LocalWriteBaseAddr'+channel]
        base = state['write_bases'][op.tensor]
        offset = tile%3*writer.ldsTotalSize
        if mxopt.enabled(writer.states.kernel, 'scale-preload'):
            offset = tile%state['stage_count']*12288-16384
        instructions = [SAddU32(dst=sgpr(base),src0=sgpr(original),src1=offset),
            RegSet('s','sgprLocalWriteBaseAddr'+channel,base)]
        for instruction in scheduler._emitter.emit_gr(op):
            instructions.append(instruction)
            if isinstance(instruction,BufferLoadB128):
                tags[id(instruction)] = op.tensor
                instructions.insert(-1,SNop(0,comment='n512 m0 to LDS DMA hazard'))
                groups.append(instructions);instructions=[]
        if instructions and groups:groups[-1].extend(instructions)
        groups[-1].append(RegSet('s','sgprLocalWriteBaseAddr'+channel,original))
    if not groups:groups=[[]]
    for logical,tensor in (('A','A'),('B','B'),('SA','MXSA'),('SB','MXSB')):
        if logical not in tensors:continue
        stride = 4096 if tensor=='A' else 256
        groups[-1].extend([SAddU32(dst=sgpr('Srd'+tensor),src0=sgpr('Srd'+tensor),src1=stride),
            SAddCU32(dst=sgpr('Srd'+tensor+'+1'),src0=sgpr('Srd'+tensor+'+1'),src1=0)])
        if tensor == 'A' and not lds_ring_n512_static_weight_span(writer.states.kernel):
            groups[-1].append(SSubU32(dst=sgpr('Srd'+tensor+'+2'),src0=sgpr('Srd'+tensor+'+2'),src1=stride))
    state['requests'].extend((tile,tags[id(i)]) for g in groups for i in g if isinstance(i,BufferLoadB128))
    return groups


def lds_ring_n512_reads(scheduler, writer, state, tile, half=0, scales=True):
    from tensilelite.Components.Subtile.LogicalScheduler import LRPlacement, MFMATileRange
    emitter = scheduler._emitter
    module = Module('n512 native ring operand reads')
    for tensor, extent in (('SA',1),('SB',3),('B',3)):
        if tensor in ('SA','SB') and not scales:continue
        if tensor == 'SA' and mxopt.enabled(writer.states.kernel,'AIHPBLAS-5999-compact-scales'):
            mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_n512_read(module,state,tile)
            continue
        if tensor == 'B' and mxopt.enabled(writer.states.kernel, 'wide-row-activation-copies'):
            module.add(mxopt.wide_row_activation_copies.wide_row_activation_copies_n512_reads(scheduler,writer,state,tile,half))
            continue
        info = emitter.tileInfoMap[tensor]
        saved = list(info.sharedVgprLROffset)
        registers = state['read_bases'][tensor]
        for source,destination in zip(saved,registers):
            if mxopt.enabled(writer.states.kernel, 'scale-preload') and tensor in ('SA','SB'):
                mxopt.scale_preload.scale_preload_n512_address(writer,module,state,tensor,source,destination,tile)
            else:
                offset = tile%state['stage_count']*12288-16384 if mxopt.enabled(writer.states.kernel, 'scale-preload') else tile%3*writer.ldsTotalSize
                module.add(VAddU32(dst=vgpr(destination),src0=offset,src1=vgpr(source)))
        info.sharedVgprLROffset[:] = registers
        try:
            for half in ((half,) if tensor=='B' else (0,)):
                placement = LRPlacement(tensor=tensor,mtIteration=0,
                    tiles=MFMATileRange(half,half+1,0,extent),subIterK_slot=half,partition=0)
                placement.vgpr_tile_map = copy.deepcopy(scheduler._partitions[0][half].mfma.vgpr_tile_maps[tensor])
                if mxopt.enabled(writer.states.kernel, 'scale-preload') and tensor in ('SA','SB'):
                    tiles = emitter.vgprTilesSA if tensor == 'SA' else emitter.vgprTilesSB
                    indexes = sorted(set(placement.vgpr_tile_map[0].values()))
                    for group,index in enumerate(indexes):
                        module.add(DSLoadB32(dst=vgpr(next(iter(tiles[index]))),src=vgpr(registers[0]),ds=DSModifiers(offset=group*5120+(tile*256 if tensor=='SB' and state.get('sb_fixed_panel') else 0))))
                else:
                    for instruction in emitter.emit_lr(placement,0):module.add(instruction)
        finally:info.sharedVgprLROffset[:] = saved
    return module


def lds_ring_n512_scale_fix(scheduler, module, tile):
    from rocisa.instruction import VPermB32
    emitter = scheduler._emitter
    for tensor, tiles in (('SA',emitter.vgprTilesSA),('SB',emitter.vgprTilesSB)):
        if tensor=='SA' and mxopt.enabled(emitter.kernel,'AIHPBLAS-5999-compact-scales'):continue
        mapping = scheduler._partitions[0][0].mfma.vgpr_tile_maps[tensor][0]
        indexes = sorted(set(mapping.values()))
        for position,index in enumerate(indexes):
            source = indexes[min(position+1,len(indexes)-1)]
            current = next(iter(tiles[index]))
            adjacent = next(iter(tiles[source]))
            module.add(VPermB32(dst=vgpr(current),src0=vgpr(adjacent),src1=vgpr(current),
                src2=vgpr(emitter.tileInfoMap[tensor].scalePermSelVgpr)))
    if not (emitter.kernel['PrefetchLocalRead'] and tile<19) and not mxopt.enabled(emitter.kernel,'AIHPBLAS-5999-compact-scales'):
        module.add(SNop(2,comment='n512 native scale selection to MFMA'))


def lds_ring_n512_emit(scheduler, writer, kernel):
    """Three-stage exact owner, retaining the untouched native fallback."""
    module = Module('n512 three-stage activation and scale ring')
    fallback = Label(writer.labels.getNameInc('MxoptN512Native'), '')
    for register,value in (('SizeI',1152),('SizeJ',512),('SizeL',5120),('LoopCounterL',20)):
        module.add(SCmpEQU32(src0=sgpr(register),src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    if mxopt.enabled(kernel, 'early-weight-loads'):
        module.add(SCmpEQU32(src0=sgpr('MxoptN512Early'),src1=1))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    if mxopt.enabled(kernel, 'direct-epilogue-entry'):
        mxopt.direct_epilogue_entry.direct_epilogue_entry_n512_guard(writer,module,fallback)
    for atom in getattr(writer,'_deferredPreloopLraModules',[]) or []:module.add(atom)
    scalar = writer.sgprPool.checkOut(3,tag='n512 ring write bases',preventOverflow=False)
    vector = writer.vgprPool.checkOut(6,tag='n512 ring addresses',preventOverflow=False)
    state = dict(write_bases=dict(B=scalar,SA=scalar+1,SB=scalar+2),
        read_bases=dict(B=[vector,vector+1],SA=[vector+2],SB=[vector+3]),
        weight_address=[vector+4,vector+5],requests=[],kernel=kernel)
    config = dict(activation_stages=3,activation_distance=2,weight_banks=3,weight_distance=2)
    if mxopt.enabled(kernel,'activation-lookahead'):
        mxopt.activation_lookahead.activation_lookahead_n512_config(kernel, config)
    if mxopt.enabled(kernel,'prefetch-lookahead'):
        mxopt.prefetch_lookahead.prefetch_lookahead_n512_config(kernel, config)
    state.update(stage_count=config['activation_stages'],weight_count=config['weight_banks'])
    mxopt.preshuffle_to_registers.preshuffle_to_registers_n512_ring_allocate(writer,module,state)
    if kernel['PrefetchLocalRead']:
        lds_ring_n512_allocate_operand_banks(scheduler,writer,state)
    if mxopt.enabled(kernel,'AIHPBLAS-5999-compact-scales'):
        mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_n512_allocate(writer,module,state)
    if mxopt.enabled(kernel, 'wide-row-activation-copies'):
        mxopt.wide_row_activation_copies.wide_row_activation_copies_n512_allocate(writer,module,state)
    from tensilelite.Components.Subtile.Kernel import initVgprTilesToZero
    module.add(initVgprTilesToZero(writer,kernel,scheduler._emitter.dtileInfo))
    module.add(SMovB32(dst=sgpr('SrdA+2'),src=64*5120))
    if mxopt.enabled(kernel, 'scale-preload'):
        mxopt.scale_preload.scale_preload_n512_panels(writer,module,state)
    separate = mxopt.enabled(kernel, 'activation-lookahead')
    for tile in range(config['weight_distance'] if separate else 2):
        for group in lds_ring_n512_issue(scheduler,writer,module,state,tile,('A',) if separate else ('A','B','SA','SB')):
            for instruction in group:module.add(instruction)
    if separate:
        for tile in range(11 if mxopt.enabled(kernel,'grouped-activation-prefetch') else config['activation_distance']):
            for group in lds_ring_n512_issue(scheduler,writer,module,state,tile,('B',)):
                for instruction in group:module.add(instruction)
    if kernel['PrefetchLocalRead']:
        lds_ring_n512_operand_bank(scheduler,state,0)
        lds_ring_n512_publish_operands(module,state,0)
        module.add(lds_ring_n512_reads(scheduler,writer,state,0))
        module.add(lds_ring_n512_reads(scheduler,writer,state,0,half=1,scales=False))
    for tile in range(20):
        front_weights = mxopt.enabled(kernel,'copy-issue-order') and mxopt.copy_issue_order.copy_issue_order_n512_front_weights(kernel,separate)
        if kernel['PrefetchLocalRead']:
            lds_ring_n512_operand_bank(scheduler,state,tile)
            lds_ring_n512_publish_operands(module,state,min(tile+1,19),local_reads=True)
        else:
            lds_ring_n512_publish_operands(module,state,tile)
            module.add(lds_ring_n512_reads(scheduler,writer,state,tile))
            module.add(SWaitCnt(dscnt=0))
        lds_ring_n512_scale_fix(scheduler,module,tile)
        if mxopt.enabled(kernel,'AIHPBLAS-5999-compact-scales'):
            mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_n512_extract(module,state,tile)
        if front_weights and tile+config['weight_distance']<20:
            for group in lds_ring_n512_issue(scheduler,writer,module,state,tile+config['weight_distance'],('A',)):
                for request in group:module.add(request)
        if kernel['PrefetchLocalRead'] and tile<19:
            lds_ring_n512_operand_bank(scheduler,state,tile+1)
            module.add(lds_ring_n512_reads(scheduler,writer,state,tile+1))
            module.add(lds_ring_n512_reads(scheduler,writer,state,tile+1,half=1,scales=False))
            lds_ring_n512_operand_bank(scheduler,state,tile)
        weights = [i for i,request in enumerate(state['requests']) if request==(tile,'A')]
        if weights:module.add(SWaitCnt(vlcnt=len(state['requests'])-weights[-1]-1))
        if separate:
            groups = lds_ring_n512_issue(scheduler,writer,module,state,tile+config['weight_distance'],('A',)) if not front_weights and tile+config['weight_distance']<20 else []
            future_tiles = mxopt.grouped_activation_prefetch.grouped_activation_prefetch_n512_refills(kernel,tile,config['activation_distance']) if mxopt.enabled(kernel,'grouped-activation-prefetch') else ([tile+config['activation_distance']] if tile+config['activation_distance']<20 else [])
            for future in future_tiles:
                groups += lds_ring_n512_issue(scheduler,writer,module,state,future,('B',))
        else:
            groups = lds_ring_n512_issue(scheduler,writer,module,state,tile+2) if tile<18 else []
        mfmas = mxopt.preshuffle_to_registers.preshuffle_to_registers_n512_ring_mfmas(scheduler,state,tile)
        for index,instruction in enumerate(mfmas[0]+mfmas[1]):
            if index == 3:
                if not (mxopt.enabled(kernel,'ring-barrier-removal') and mxopt.ring_barrier_removal.ring_barrier_removal_n512_reuse_is_private(kernel)):
                    module.add(SBarrier(comment='n512 low-half read reuse frontier'))
                if not kernel['PrefetchLocalRead']:
                    module.add(lds_ring_n512_reads(scheduler,writer,state,tile,half=1,scales=False))
                if not kernel["PrefetchLocalRead"]:module.add(SWaitCnt(dscnt=0))
                if not (mxopt.enabled(kernel,'coalesced-lds-reuse') and mxopt.coalesced_lds_reuse.coalesced_lds_reuse_n512_whole_stage(kernel)):
                    module.add(SBarrier(comment='n512 high-half publication frontier'))
            # Preserve request cohort order while distributing over six MFMA slots.
            count = (len(groups)+5-index)//(6-index) if index<6 and (not front_weights or index>=3) else 0
            for _ in range(count):
                for request in groups.pop(0):module.add(request)
            module.add(instruction)
        assert not groups
        if not (mxopt.enabled(kernel,'ring-barrier-removal') and mxopt.ring_barrier_removal.ring_barrier_removal_n512_reuse_is_private(kernel)):
            module.add(SBarrier(comment='n512 high-half read reuse frontier'))
    module.add(SWaitCnt(vlcnt=0,dscnt=0,comment='n512 retire ring before generic store scratch'))
    if not mxopt.enabled(kernel, 'custom-store-epilogue'):
        module.add(SMovB32(dst=sgpr('LoopCounterL'),src=0))
        module.add(SMovB32(dst=sgpr('GSUSumIdx'),src=0))
        for name in ('GSULog2BpeC','GSULog2BpeD'):
            module.add(SMovB32(dst=sgpr(name),src=1))
    native_store = kernel.get('PostLoopStoreInNll') and not mxopt.enabled(kernel, 'custom-store-epilogue')
    if not native_store:
        module.add(SBranch(labelName=writer._mxoptN512DirectStore.getLabelName() if mxopt.enabled(kernel, 'direct-epilogue-entry') else 'label_SkipToEnd'))
    writer.vgprPool.checkIn(state['weight_lease'])
    if kernel['PrefetchLocalRead']:
        for tensor,banks in state['operand_banks'].items():setattr(scheduler._emitter,'vgprTiles'+tensor,banks[0])
        writer.vgprPool.checkIn(state['operand_lease'])
    if mxopt.enabled(kernel,'AIHPBLAS-5999-compact-scales'):
        writer.vgprPool.checkIn(state['compact_lease'])
    if mxopt.enabled(kernel, 'wide-row-activation-copies'):
        writer.vgprPool.checkIn(state['wide_lease'])
        writer.sgprPool.checkIn(state['wide_wave'])
    writer.vgprPool.checkIn(vector)
    writer.sgprPool.checkIn(scalar)
    if native_store:
        module.add(SCmpEQU32(src0=sgpr('PostLoopFusedStore'),src1=1))
        module.add(SCBranchSCC0(labelName='label_SkipToEnd'))
        if 'SrdD' in writer.sgprs:
            module.add(RegSet('s','sgprSrdD',writer.sgprs['SrdD']))
            module.add(writer.buildSubtileStoreInitModule(kernel,skipUndefine=True,channels=['D'],
                labelSuffix=writer.labels.getNameInc('N512FusedSrd'),noMultipleBuffer=True))
        store = writer.buildSubtileFusedStore(kernel,writer.tPA,writer.tPB)
        for kind, payload in writer.states.subtileHoistedStoreInit or []:
            for instruction in payload if isinstance(payload,list) else [payload]:
                module.add(instruction)
        writer.states.subtileHoistedStoreInit = None
        module.add(store)
        module.add(SEndpgm())
    module.add(fallback)
    return module


def lds_ring_n512_allocate_operand_banks(scheduler, writer, state):
    # Preserve native PLR across K tiles with disjoint current/future operands.
    from tensilelite.Components.Subtile.Kernel import RegisterTileInfo
    emitter=scheduler._emitter
    originals={tensor:getattr(emitter,'vgprTiles'+tensor) for tensor in ('B','SA','SB')}
    count=sum(len(list(tile)) for tiles in originals.values() for tile in tiles)
    base=writer.vgprPool.checkOutAligned(count,4,tag='n512 native PLR operand banks',preventOverflow=False)
    state['operand_lease']=base;state['operand_banks']={}
    for tensor,tiles in originals.items():
        copies=[]
        for tile in tiles:
            copy=RegisterTileInfo(writer.vgprPool)
            for _ in tile:copy.append(base);base+=1
            copies.append(copy)
        state['operand_banks'][tensor]=[tiles,copies]


def lds_ring_n512_operand_bank(scheduler, state, tile):
    for tensor,banks in state['operand_banks'].items():setattr(scheduler._emitter,'vgprTiles'+tensor,banks[tile%2])


def lds_ring_n512_publish_operands(module, state, tile, local_reads=False):
    latest=max(i for i,request in enumerate(state['requests']) if request[0]==tile and request[1]!='A')
    module.add(SWaitCnt(vlcnt=len(state['requests'])-latest-1,dscnt=0 if local_reads else -1))
    if not (mxopt.enabled(state['kernel'],'coalesced-lds-reuse')
            and mxopt.coalesced_lds_reuse.coalesced_lds_reuse_n512_publish_once(state['kernel'],state,tile)):
        module.add(SBarrier(comment='n512 current ring stage published'))
