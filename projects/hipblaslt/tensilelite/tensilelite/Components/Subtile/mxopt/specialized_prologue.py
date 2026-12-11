# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native specialized-prologue emission hooks."""
from contextlib import nullcontext
from types import SimpleNamespace

from rocisa.instruction import SAndB32, SCBranchSCC1, SLShiftRightB32, VAddU32, VAndB32, VLShiftLeftB32, VLShiftRightB32
from tensilelite.Components.Subtile import mxopt
from rocisa.instruction import VBfeU32, VLShiftLeftAddU32, VXorB32, VOrB32, VMulLOU32, VReadfirstlaneB32
from rocisa.code import Module, Label, RegSet
from rocisa.instruction import SCmpGeU32, SSubU32
from rocisa.container import sgpr, vgpr
from rocisa.instruction import SCmpEQU32, SCmpLtU32, SCBranchSCC0, SBranch, SWaitCnt, SMovB32, SMovB64, SMulI32, SAddU32, SAddCU32, SXorB32, SOrB32, SCSelectB32, VMovB32

from .common import common_lds_offset

from copy import deepcopy
from tensilelite.Components.Subtile.mxopt.common import common_has_a_panel
from tensilelite.Components.Subtile.mxopt.common import common_build_scale_panels

def specialized_prologue_build_entry_dispatch(_lraModule, _lraScaleModule, _lraSwapModule, kernel, module, mxfp8GeneratedAtoms, self):
    if mxopt.variant(kernel, 'specialized-prologue') == 'n512':
        return specialized_prologue_n512_entry(self,kernel,mxfp8GeneratedAtoms+[_lraModule,_lraSwapModule,_lraScaleModule])
    if mxopt.variant(kernel, 'specialized-prologue') == 'mt128':
        return specialized_prologue_mt128_entry(self, kernel)
    ready = Label(self.labels.getNameInc("Mxfp8GeneratedLoopSetup"), "")
    if mxopt.enabled(kernel, 'lds-ring'):
        ready = mxopt.lds_ring.lds_ring_create_preloop_labels(self)
    atoms = mxfp8GeneratedAtoms + [_lraModule, _lraSwapModule, _lraScaleModule]
    if mxopt.enabled(kernel, 'lds-ring'):
        atoms = mxopt.lds_ring.lds_ring_build_entry_addresses(kernel, mxfp8GeneratedAtoms, self)
    self._mxfp8GeneratedEntryModule.add(specialized_prologue_build_specialized_entry(
        self, kernel, self._mxfp8GeneratedEntryArgs, atoms, ready))
    if not mxopt.enabled(kernel, "kernarg-preload-loads") and not mxopt.enabled(kernel, "lds-ring"):
      module.add(ready)
    return ready

def specialized_prologue_create_direct_entry(moduleArgs, self):
    self._mxfp8GeneratedDirectEntry = Module("Mxfp8 native preload entry")
    self._mxfp8GeneratedDirectFallback = Label(self.labels.getNameInc("Mxfp8NativePreloadFallback"), "")
    moduleArgs.add(self._mxfp8GeneratedDirectEntry)
    moduleArgs.add(self._mxfp8GeneratedDirectFallback)

def specialized_prologue_capture_direct_entry_arguments(preloadLoads, preloadMoves, self):
    self._mxfp8GeneratedEntryModule = self._mxfp8GeneratedDirectEntry
    self._mxfp8GeneratedEntryArgs.update(direct=True,
        loads=deepcopy(preloadLoads), moves=deepcopy(preloadMoves),
        rawFallback=self._mxfp8GeneratedDirectFallback,
        commonBytes=self.states.userArgsInfo.commonArgsSize)

def specialized_prologue_check_optional_pointers(bad, extBias, extSav, m, self):
    specialized_prologue_fold_optional_pointers(self,m,bad,extSav,extBias)

def specialized_prologue_capture_entry_arguments(kernel, moduleArgs, perloadLabelLoadEnd, preloadLoads, preloadMoves, preloadSgprStartIdx, self, sgprArgType, sgprNumsOfGemm):
    self._mxfp8GeneratedEntryModule = Module("Mxfp8 generated entry placeholder")
    self._mxfp8GeneratedEntryArgs = dict(preload=preloadSgprStartIdx,
        argType=sgprArgType, gemms=sgprNumsOfGemm, ready=perloadLabelLoadEnd,
        consts={n:self.sgprs[n] for n in self.persistentConstVgprNames(kernel) if n in self.sgprs})
    if mxopt.enabled(
        kernel,
        'specialized-prologue', exclude_variants=('mt16',)) and mxopt.variant(
        kernel,
        'specialized-prologue',
    ) not in ('geometry', 'mt128', 'n512'): mxopt.specialized_prologue.specialized_prologue_capture_direct_entry_arguments(
            preloadLoads,
            preloadMoves,
            self,
        )
    else:
      if mxopt.variant(kernel, 'specialized-prologue') != 'n512':
          moduleArgs.add(self._mxfp8GeneratedEntryModule)
      if mxopt.variant(kernel, 'specialized-prologue') == 'mt128':
          self.sgprPool.checkIn(self._mxoptMt128EntrySgpr)


def specialized_prologue_map_n128(kernel,module,raw,row,token):
    if mxopt.enabled(
        kernel,
        'AIHPBLAS-5998-preshuffle',
    ): mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_map_n128_weight_rows(
            module,
            raw,
            row,
            token,
        )
    else:
        module.add(SAndB32(dst=sgpr(token),src0=sgpr(raw),src1=1))
        module.add(SLShiftRightB32(dst=sgpr(row),src=sgpr(raw),shiftHex=1))

def specialized_prologue_build_specialized_entry(writer, kernel, entry, atoms, ready):
    module = Module("Mxfp8GeneratedPrologue")
    terminal = mxopt.enabled(kernel, "epilogue-trim") and writer.states.postLoopStoreInNll
    mt0=kernel["MacroTile0"]
    descriptorM=kernel.get("MxDescriptorM",4096)
    k=mxopt.common.common_exact_shape_k(kernel)
    stages=mxopt.common.common_k_stages(kernel)
    scaleBytes=mxopt.common.common_scale_bytes(kernel)
    n128=mxopt.common.common_has_n128_output(kernel)
    groups=descriptorM//mt0*(2 if n128 else 1)
    fallback = Label(writer.labels.getNameInc('Mxfp8GeneratedReject'), '')
    rawFallback = entry.get('rawFallback', entry['ready'])
    direct = entry.get('direct', False)
    rawWg = entry['preload'] + writer.states.numSgprPreload
    for reg in ([] if direct and mxopt.enabled(kernel, "preshuffle-to-registers") else [rawWg+1, rawWg+2]):
        module.add(SCmpEQU32(src0=sgpr(reg), src1=0))
        module.add(SCBranchSCC0(labelName=rawFallback.getLabelName()))
    prefetchEligibility = (direct and mxopt.enabled(kernel, "lds-ring")
                           and writer._plsinFusedFlagEligible(kernel))
    overlapGeometry = mxopt.enabled(kernel, "lds-ring")
    count = 8 if prefetchEligibility else 5
    with writer.allocTmpSgpr(count, alignment=2, tag='mxfp8GeneratedEntry') as tmp:
        available = [v for v in range(tmp.idx, tmp.idx+count) if v not in range(rawWg, rawWg+3)]
        if prefetchEligibility:
            assert len(available)==8, 'native eligibility temporaries overlap hardware workgroup inputs'
        bad, off = available[:2]
        if direct:
            if mxopt.enabled(
                kernel,
                'preshuffle-to-registers',
            ): mxopt.preshuffle_to_registers.preshuffle_to_registers_combine_unused_workgroup_ids(
                    bad,
                    module,
                    rawWg,
                )
            else:
                module.add(SMovB32(dst=sgpr(bad), src=0))
            commonChecks = [(entry['preload'],1), (entry['preload']+1,0), (entry['preload']+2,0x40010001),
                                    (entry['preload']+3,groups), (entry['preload']+4,descriptorM),
                                    (entry['preload']+5,128 if n128 else 32), (entry['preload']+6,1),
                                    (entry['preload']+7,k)]
            for regIndex, value in commonChecks:
                module.add(SXorB32(dst=sgpr(off),src0=sgpr(regIndex),src1=value))
                module.add(SOrB32(dst=sgpr(bad),src0=sgpr(bad),src1=sgpr(off)))
            module.add(SCmpEQU32(src0=sgpr(bad),src1=0))
            module.add(SCBranchSCC0(labelName=rawFallback.getLabelName()))
            module.add(SAddU32(dst=sgpr('KernArgAddress'),src0=sgpr('KernArgAddress'),src1=entry['commonBytes']))
            module.add(SAddCU32(dst=sgpr('KernArgAddress+1'),src0=sgpr('KernArgAddress+1'),src1=0))
            module.add(entry['loads'])
            module.add(entry['moves'])
            module.add(SMovB32(dst=sgpr(entry['argType']),src=0))
            module.add(SMovB32(dst=sgpr(entry['gemms']),src=1))
        if prefetchEligibility:
            names,sizes=writer.states.numStoreSgprNames,writer.states.numStoreSgprNameSizes
            offsets=sorted(writer.argLoader.getOffset()+sum(sizes[:names.index(name)])*4
                           for name in ('AddressScaleAlphaVec','AddressBias','AddressScaleA','AddressScaleB'))
            assert offsets==list(range(offsets[0],offsets[0]+32,8)), 'native optional pointers must form one 32-byte argument group'
            module.add(writer.argLoader.loadKernArg(tmp.idx,'KernArgAddress',sgprOffset=hex(offsets[0]),dword=8))
        if n128:
            specialized_prologue_map_n128(kernel,module,rawWg,writer.sgprs['WorkGroup0'],writer.sgprs['WorkGroup1'])
        if mxopt.enabled(kernel, 'kernarg-preload-loads'):
            mxopt.kernarg_preload_loads.kernarg_preload_loads_load_weights_before_arguments(
                kernel,
                module,
                n128,
                rawWg,
                writer,
            )
        if overlapGeometry:
            module.add(SMovB32(dst=sgpr('PersistentIterationEnd'),src=sgpr(rawWg)))
            module.add(SMovB32(dst=sgpr('PersistentIteration'),src=sgpr(entry['argType'])))
            module.add(SMovB32(dst=sgpr('StreamKLocalStart'),src=sgpr(entry['gemms'])))
            module.add(VMovB32(dst=vgpr('Serial'),src=vgpr(0)))
            for atom in atoms:module.add(atom)
            module.add(SMovB32(dst=sgpr(rawWg),src=sgpr('PersistentIterationEnd')))
            module.add(SMovB32(dst=sgpr(entry['argType']),src=sgpr('PersistentIteration')))
            module.add(SMovB32(dst=sgpr(entry['gemms']),src=sgpr('StreamKLocalStart')))
        module.add(SWaitCnt(kmcnt=0))
        if prefetchEligibility:
            flag='PostLoopFusedStore'
            module.add(SMovB32(dst=sgpr(flag),src=0))
            for i in range(8):
                module.add(SOrB32(dst=sgpr(flag),src0=sgpr(flag),src1=sgpr(tmp.idx+i)))
            if kernel['ProblemType']['UseBeta']:
                module.add(SOrB32(dst=sgpr(flag),src0=sgpr(flag),src1=sgpr('Beta')))
            module.add(SXorB32(dst=sgpr(off),src0=sgpr('Alpha'),src1=0x3f800000))
            module.add(SOrB32(dst=sgpr(flag),src0=sgpr(flag),src1=sgpr(off)))
            module.add(SCmpEQU32(src0=sgpr(flag),src1=0))
            module.add(SCSelectB32(dst=sgpr(flag),src0=1,src1=0))
        module.add(SMovB32(dst=sgpr(bad), src=0))
        fields = [(entry['argType'], 0), (entry['gemms'], 1),
                  (entry['preload']+2, 0x40010001), (entry['preload']+3, groups),
                  ('SizeI', descriptorM), ('SizeJ', 128 if n128 else 32), ('SizeK', 1), ('SizesSum', k),
                  ('StrideA0I', k), ('StrideB1J', k), ('StrideD1J', descriptorM)]
        if direct:
            fields = fields[-3:]
        if mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
            mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_require_scale_stride(fields, kernel)
        if mxopt.enabled(kernel, 'lds-ring'):
            mxopt.lds_ring.lds_ring_require_unit_alpha(fields)
        if prefetchEligibility and mxopt.enabled(kernel, 'preshuffle-to-registers'):
            mxopt.preshuffle_to_registers.preshuffle_to_registers_require_fused_store(fields)
        aliases = {'SizeI': ('SizesFree',0), 'SizeJ': ('SizesFree',1), 'SizeK': ('SizesFree',2),
                   'StrideA0I': ('StridesA',0), 'StrideB1J': ('StridesB',0), 'StrideD1J': ('StridesD',0)}
        for name, value in fields:
            key, delta = aliases.get(name, (name,0))
            reg = writer.sgprs[key]+delta if isinstance(name, str) else name
            module.add(SXorB32(dst=sgpr(off), src0=sgpr(reg), src1=value))
            module.add(SOrB32(dst=sgpr(bad), src0=sgpr(bad), src1=sgpr(off)))
        module.add(SCmpEQU32(src0=sgpr(bad), src1=0))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
        module.add(SCmpLtU32(src0=sgpr(rawWg), src1=groups))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
        if mxopt.enabled(kernel, 'entry-fill'):
            mxopt.entry_fill.entry_fill_load_entry_activation_tiles(bad, kernel, module, mt0, n128, off, rawWg, writer)
        def reg(name, offset=0):
            return sgpr(writer.sgprs[name]+offset)
        module.add(VMovB32(dst=vgpr('Serial'), src=vgpr(0)))
        # Preserve the native persistent constants before SRDs reuse their SGPRs.
        for name, source in ([] if terminal else entry['consts'].items()):
            module.add(VMovB32(dst=vgpr(writer.states.persistentConstVgprs[name]), src=sgpr(source)))
        if not terminal and 'PersistentWorkGroupIndex' in getattr(writer.states, 'persistentConstVgprs', {}):
            module.add(VMovB32(dst=vgpr(writer.states.persistentConstVgprs['PersistentWorkGroupIndex']), src=sgpr(rawWg)))
        if n128:
            specialized_prologue_map_n128(kernel,module,rawWg,writer.sgprs['WorkGroup0'],writer.sgprs['WorkGroup1'])
        else:module.add(SMovB32(dst=reg('WorkGroup0'), src=sgpr(rawWg)))
        if overlapGeometry:
            for i,rl in enumerate(writer.states.b.tileInfo.localSubtilesRegister):
                for index in rl:module.add(SMovB32(dst=sgpr(index),src=i*16*k))
        for name, value in [('WorkGroup1',0),('WorkGroup2',0),('ArgType',0),
                            ('StaggerU',0),('WGM',0x40010001),('NumWorkGroups0',descriptorM//mt0),
                            ('NumWorkGroups1',2 if n128 else 1),('StreamKLocalStart',0),('StreamKLocalEnd',stages),
                            ('StridesMXSA',scaleBytes if mxopt.enabled(
                                kernel,
                                'AIHPBLAS-5999-compact-scales',
                            ) else k),('StridesMXSB',k)]:
            if (not terminal or name in ('WorkGroup1','WorkGroup2')) and not (n128 and name in ('WorkGroup0','WorkGroup1')):
                module.add(SMovB32(dst=reg(name), src=value))
        if not terminal:
            module.add(SMulI32(dst=reg('PersistentIterationEnd'), src0=sgpr(rawWg) if n128 else reg('WorkGroup0'), src1=stages))
            module.add(SAddU32(dst=reg('PersistentIterationEnd'), src0=reg('PersistentIterationEnd'), src1=stages))
            module.add(SMovB32(dst=reg('PersistentIteration'), src=reg('PersistentIterationEnd')))
        for tc, mult, records in [('A',mt0*k,(mt0-1)*k+256),('MXSA',scaleBytes if mxopt.enabled(
                kernel,
                'AIHPBLAS-5999-compact-scales',
            ) else k,scaleBytes if mxopt.enabled(
                kernel,
                'AIHPBLAS-5999-compact-scales',
            ) else 256),('B',64*k if n128 else 0,80896 if n128 else 31*k+256),('MXSB',2560 if n128 else 0,2560 if n128 else 256)]:
            if mxopt.enabled(kernel, 'entry-fill') and tc in ('B', 'MXSA', 'MXSB'):
                continue
            if tc == 'A' and mxopt.enabled(kernel, 'AIHPBLAS-5998-preshuffle'):
                records = mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_weight_panel_records(mt0, kernel)
            if tc=='MXSA' and mt0==16:
                module.add(SLShiftRightB32(dst=sgpr(off),shiftHex=1,src=reg('WorkGroup0')))
                module.add(SMulI32(dst=sgpr(off),src0=sgpr(off),src1=mult))
            else:
                module.add(SMulI32(dst=sgpr(off), src0=reg('WorkGroup1' if n128 and tc in ('B','MXSB') else 'WorkGroup0'), src1=mult))
            module.add(SAddU32(dst=reg('Srd'+tc), src0=reg('Address'+tc), src1=sgpr(off)))
            module.add(SAddCU32(dst=reg('Srd'+tc,1), src0=reg('Address'+tc,1), src1=0))
            module.add(SMovB32(dst=reg('Srd'+tc,2), src=records))
            module.add(SMovB32(dst=reg('Srd'+tc,3), src='Srd127_96'))
    if common_has_a_panel(kernel) and not mxopt.enabled(kernel, "entry-fill"):
        module.add(common_build_scale_panels(writer,kernel))
    for atom in ([] if overlapGeometry else atoms):
        if (mxopt.enabled(kernel, 'entry-fill')
            and mxopt.entry_fill.entry_fill_skip_entry_address_atom_applies(atom, writer)
        ):
            continue
        module.add(atom)

    if mxopt.enabled(kernel, 'entry-fill'):
        mxopt.entry_fill.entry_fill_restore_activation_strip_offset(module, writer)
    if common_has_a_panel(kernel):
                module.add(specialized_prologue_build_panel_read_bases(writer))
    if mxopt.enabled(kernel, 'lds-ring') and (not terminal):
        mxopt.lds_ring.lds_ring_set_fixed_k_counters(module, kernel)
    module.add(SBranch(labelName=ready.getLabelName()))
    module.add(fallback)
    if mxopt.enabled(kernel, 'kernarg-preload-loads'):
        mxopt.kernarg_preload_loads.kernarg_preload_loads_drain_early_loads(module)
    module.add(SBranch(labelName=entry['ready'].getLabelName()))
    return module

def specialized_prologue_fold_optional_pointers(writer,module,bad,extSav,extBias):
    """Issue native SAV/bias/scalar-scale eligibility reads together; keep generic ABI routing."""
    fields=('AddressScaleAlphaVec','AddressBias','AddressScaleA','AddressScaleB')
    names,sizes=writer.states.numStoreSgprNames,writer.states.numStoreSgprNameSizes
    with writer.allocTmpSgpr(8,alignment=2,tag='mxfp8OptionalPointerFold') as st:
        external=Label(writer.labels.getNameInc('Mxfp8ExternalOptionalPointers'),'')
        done=Label(writer.labels.getNameInc('Mxfp8OptionalPointersLoaded'),'')
        writer.cmpNamedArgTypeEq(module,2,'native external epilogue pointers')
        module.add(SCBranchSCC1(labelName=external.getLabelName()))
        for i,name in enumerate(fields):
            offset=writer.argLoader.getOffset()+sum(sizes[:names.index(name)])*4
            module.add(writer.argLoader.loadKernArg(st.idx+2*i,'KernArgAddress',sgprOffset=hex(offset),dword=2))
        module.add(SBranch(labelName=done.getLabelName()))
        module.add(external)
        for i,offset in enumerate((extSav,extBias,writer.externalArgLoader.getOffset(),writer.externalArgLoader.getOffset()+writer.states.userArgsInfo.scaleASize)):
            module.add(writer.argLoader.loadKernArg(st.idx+2*i,'KernArgAddress',sgprOffset=hex(offset),dword=2))
        module.add(done)
        module.add(SWaitCnt(kmcnt=0,comment='native optional-pointer eligibility group'))
        for i in range(8):
            module.add(SOrB32(dst=sgpr(bad),src0=sgpr(st.idx+i),src1=sgpr(bad)))



def specialized_prologue_build_panel_read_bases(writer):
    module=Module('Mxfp8 native panel LR bases')
    ti=writer.states.mxsa.tileInfo
    v=ti.sharedVgprLROffset[0]
    module.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr('Serial')))
    module.add(VLShiftRightB32(dst=vgpr(v),shiftHex=4,src=vgpr(v)))
    if (mxopt.common.common_uses_two_wave_layout(writer.states.kernel)):
        wave=writer.vgprPool.checkOut(1,tag='mxfp8PanelLRWave')
        module.add(VLShiftRightB32(dst=vgpr(wave),shiftHex=6,src=vgpr('Serial')))
        module.add(VLShiftLeftB32(dst=vgpr(wave),shiftHex=8,src=vgpr(wave)))
        module.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(wave)))
        module.add(VLShiftLeftB32(dst=vgpr(wave),shiftHex=3,src=vgpr(wave)))
        if (mxopt.enabled(writer.states.kernel, 'scale-preload')
            and mxopt.scale_preload.scale_preload_add_scale_wave_offset_applies(writer)
        ):
            mxopt.scale_preload.scale_preload_add_scale_wave_offset(module, wave, writer)
        writer.vgprPool.checkIn(wave)
    module.add(VAddU32(dst=vgpr(v),src0=common_lds_offset(writer, 'MXSA'),src1=vgpr(v)))
    if mxopt.enabled(writer.states.kernel, 'aligned-scale-reads'):
        mxopt.aligned_scale_reads.aligned_scale_reads_hoist_scale_address_and_shift(module, v, writer)
    return module


def specialized_prologue_can_create_direct_entry(kernel):
    """Select the create direct entry path."""
    return mxopt.variant(kernel, 'specialized-prologue') not in ('geometry', 'mt128', 'n512')


def specialized_prologue_can_check_optional_pointers(kernel):
    """Select the check optional pointers path."""
    return kernel['ProblemType']['UseScaleAlphaVec'] and kernel['ProblemType']['UseBias']


def specialized_prologue_can_assign_derived_parameters(printRejectionReason, state):
    """Validate the fixed owner before K-loop hooks are installed."""
    if mxopt.variant(state, 'specialized-prologue') in ('mt16', 'n512'):
        return False
    return mxopt.common.common_reject_unsupported_exact_geometry(printRejectionReason, state)


def specialized_prologue_mt128_owner_guard(writer, module):
    ready = Label(writer.labels.getNameInc('MxoptMt128OwnerReady'), '')
    module.add(SCmpEQU32(src0=sgpr('MxoptSpecializedEntry'),src1=1))
    module.add(SCBranchSCC1(labelName=ready.getLabelName()))
    return ready


def specialized_prologue_mt128_allocate(writer, module):
    module.add(writer.defineSgpr('MxoptSpecializedEntry', 1))
    writer._mxoptMt128EntrySgpr=writer.sgprPool.checkOutAligned(16,4,tag='mxopt entry scratch',preventOverflow=False)


def specialized_prologue_mt128_entry(writer, kernel):
    module = Module('mxopt mt128 guarded native setup')
    entry = writer._mxfp8GeneratedEntryArgs
    mapping = 0x40000010 | (kernel['WorkGroupMappingXCC'] << 16)
    reject = Label(writer.labels.getNameInc('MxoptMt128SetupReject'), '')
    ready = Label(writer.labels.getNameInc('MxoptMt128SetupReady'), '')
    writer._mxoptMt128EntryLabel = ready
    module.add(SMovB32(dst=sgpr('MxoptSpecializedEntry'),src=0))
    # Preload entry has already advanced KernArgAddress past the 16-byte common header.
    names,sizes=writer.states.numStoreSgprNames,writer.states.numStoreSgprNameSizes
    offset=min(writer.argLoader.getOffset()+sum(sizes[:names.index(name)])*4
        for name in ('AddressScaleAlphaVec','AddressBias','AddressScaleA','AddressScaleB'))
    optional = writer._mxoptMt128EntrySgpr+8
    module.add(writer.argLoader.loadKernArg(optional,'KernArgAddress',sgprOffset=hex(offset),dword=8))
    # Shape, A pointer and header are hardware-preloaded; issue weights before waiting for the other arguments.
    for register,value in [(entry['argType'],0),(entry['gemms'],1),
            (entry['preload']+2,mapping),(entry['preload']+3,200),
            ('SizeI',25600),('SizeJ',32),('SizeK',1),('SizeL',6144)]:
        module.add(SCmpEQU32(src0=sgpr(register),src1=value))
        module.add(SCBranchSCC0(labelName=reject.getLabelName()))
    raw = entry['preload']+writer.states.numSgprPreload
    module.add(VMovB32(dst=vgpr('Serial'),src=vgpr(0)))
    mxopt.prologue_trim.prologue_trim_mt128_issue(writer,kernel,module,writer._mxoptMt128EntrySgpr,raw)
    module.add(SWaitCnt(kmcnt=0))
    for register,value in [('StrideA0I',6144),('StrideB1J',6144),('StrideD1J',25600),('Alpha',0x3f800000),('Beta',0)]:
        module.add(SCmpEQU32(src0=sgpr(register),src1=value))
        module.add(SCBranchSCC0(labelName=reject.getLabelName()))
    for index in range(1,8):
        module.add(SOrB32(dst=sgpr(optional),src0=sgpr(optional),src1=sgpr(optional+index)))
    module.add(SCmpEQU32(src0=sgpr(optional),src1=0))
    module.add(SCBranchSCC0(labelName=reject.getLabelName()))
    with nullcontext(SimpleNamespace(idx=writer._mxoptMt128EntrySgpr)) as lease:
        # Reuse the early weight remap and byte offset after its requests issue.
        module.add(SMovB32(dst=sgpr('WorkGroup0'),src=sgpr(lease.idx+6)))
        for tensor,records in [('A',128*6144),('B',31*6144+256),('MXSB',6144)]:
            if tensor=='A':
                module.add(SMovB32(dst=sgpr(entry['gemms']),src=sgpr(lease.idx+4)))
                module.add(SAddU32(dst=sgpr(writer.sgprs['Srd'+tensor]),src0=sgpr('Address'+tensor),src1=sgpr(entry['gemms'])))
                module.add(SAddCU32(dst=sgpr(writer.sgprs['Srd'+tensor]+1),src0=sgpr('Address'+tensor+'+1'),src1=0))
            else:
                module.add(SMovB64(dst=sgpr(writer.sgprs['Srd'+tensor],2),src=sgpr('Address'+tensor,2)))
            module.add(SMovB32(dst=sgpr(writer.sgprs['Srd'+tensor]+2),src=records))
            module.add(SMovB32(dst=sgpr(writer.sgprs['Srd'+tensor]+3),src='Srd127_96'))
    module.add(specialized_prologue_mt128_geometry(writer, entry))
    module.add(SMovB32(dst=sgpr('MxoptSpecializedEntry'),src=1))
    module.add(SBranch(labelName=ready.getLabelName()))
    module.add(reject)
    module.add(SWaitCnt(kmcnt=0, comment='retire private optional arguments before generic scratch reuse'))
    writer._mxfp8GeneratedEntryModule.add(module)
    return ready


def specialized_prologue_mt128_geometry(writer, entry):
    """Construct only the B GR/LR and wave DMA geometry consumed by this owner."""
    module = Module('mxopt exact MT128 activation geometry')
    b = writer.states.b.tileInfo
    gr = b.sharedVgprGROffset[0]
    lr0, lr1 = b.sharedVgprLROffset
    tmp = writer.vgprPool.checkOut(4, tag='mxopt activation geometry')
    row, column, value = (tmp+i for i in range(3))
    wave_s, scratch_s = entry['gemms'], entry['argType']
    module.add(VReadfirstlaneB32(dst=sgpr(wave_s),src=vgpr('Serial')))
    module.add(SLShiftRightB32(dst=sgpr(wave_s),src=sgpr(wave_s),shiftHex=6))
    module.add(SMulI32(dst=sgpr('LocalWriteBaseAddrB'),src0=sgpr(wave_s),src1=1024))
    module.add(SAddU32(dst=sgpr('LocalWriteBaseAddrB'),src0=sgpr('LocalWriteBaseAddrB'),src1=32768))
    module.add(VAndB32(dst=vgpr(row),src0=15,src1=vgpr('Serial')))
    module.add(VBfeU32(dst=vgpr(column),src0=vgpr(row),src1=1,src2=1))
    module.add(VLShiftLeftB32(dst=vgpr(column),shiftHex=2,src=vgpr(column)))
    module.add(VBfeU32(dst=vgpr(value),src0=vgpr(row),src1=3,src2=1))
    module.add(VLShiftLeftAddU32(dst=vgpr(column),src0=vgpr(value),shiftHex=1,src1=vgpr(column)))
    module.add(VBfeU32(dst=vgpr(value),src0=vgpr('Serial'),src1=4,src2=2))
    module.add(VXorB32(dst=vgpr(column),src0=vgpr(value),src1=vgpr(column)))
    module.add(VLShiftLeftB32(dst=vgpr(row),shiftHex=7,src=vgpr(row)))
    module.add(VLShiftLeftAddU32(dst=vgpr(lr0),src0=vgpr(column),shiftHex=4,src1=vgpr(row)))
    module.add(VXorB32(dst=vgpr(value),src0=4,src1=vgpr(column)))
    module.add(VLShiftLeftAddU32(dst=vgpr(lr1),src0=vgpr(value),shiftHex=4,src1=vgpr(row)))
    for lr in (lr0,lr1):module.add(VAddU32(dst=vgpr(lr),src0=32768,src1=vgpr(lr)))
    module.add(VAndB32(dst=vgpr(row),src0=63,src1=vgpr('Serial')))
    module.add(VBfeU32(dst=vgpr(column),src0=vgpr(row),src1=4,src2=1))
    module.add(VLShiftLeftB32(dst=vgpr(column),shiftHex=2,src=vgpr(column)))
    module.add(VAndB32(dst=vgpr(value),src0=7,src1=vgpr(row)))
    module.add(VXorB32(dst=vgpr(column),src0=vgpr(value),src1=vgpr(column)))
    module.add(SAndB32(dst=sgpr(scratch_s),src0=1,src1=sgpr(wave_s)))
    module.add(SMulI32(dst=sgpr(scratch_s),src0=sgpr(scratch_s),src1=2))
    module.add(VAddU32(dst=vgpr(value),src0=sgpr(scratch_s),src1=vgpr(column)))
    module.add(VAndB32(dst=vgpr(value),src0=3,src1=vgpr(value)))
    module.add(VAndB32(dst=vgpr(column),src0=4,src1=vgpr(column)))
    module.add(VOrB32(dst=vgpr(column),src0=vgpr(column),src1=vgpr(value)))
    module.add(VLShiftRightB32(dst=vgpr(row),shiftHex=3,src=vgpr(row)))
    module.add(SMulI32(dst=sgpr(scratch_s),src0=sgpr(wave_s),src1=8))
    module.add(VAddU32(dst=vgpr(row),src0=sgpr(scratch_s),src1=vgpr(row)))
    module.add(VMulLOU32(dst=vgpr(row),src0=sgpr('StrideB1J'),src1=vgpr(row)))
    module.add(VLShiftLeftAddU32(dst=vgpr(gr),src0=vgpr(column),shiftHex=4,src1=vgpr(row)))
    writer.vgprPool.checkIn(tmp)
    return module


def specialized_prologue_mt16_gate(kernel):
    return mxopt.variant(kernel, 'specialized-prologue') == 'mt16' and mxopt.common.common_mt16_config(kernel)


def specialized_prologue_mt16_map(writer, kernel):
    module = Module('specialized-prologue MT16 DP mapping')
    fallback = Label(writer.labels.getNameInc('MxoptMt16MapGeneric'), '')
    m = kernel['MxDescriptorM']
    for register, value in [(58,0), (57,1), (59,1), (60,m//8)]:
        module.add(SCmpEQU32(src0=sgpr(register),src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    module.add(SWaitCnt(kmcnt=0))
    for register, value in [('SizeI',m),('SizeJ',32),('SizeK',1),('SizeL',5120)]:
        module.add(SCmpEQU32(src0=sgpr(register),src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    module.add(SMovB32(dst=sgpr('WorkGroup1'),src=0))
    module.add(SCmpGeU32(src0=sgpr(13),src1=m//16))
    module.add(SCSelectB32(dst=sgpr('WorkGroup1'),src0=1,src1=0))
    module.add(SMulI32(dst=sgpr(58),src0=sgpr('WorkGroup1'),src1=m//16))
    module.add(SSubU32(dst=sgpr('WorkGroup0'),src0=sgpr(13),src1=sgpr(58)))
    module.add(SMovB32(dst=sgpr('WorkGroup2'),src=0))
    module.add(SMovB32(dst=sgpr('NumWorkGroups0'),src=m//16))
    module.add(SMovB32(dst=sgpr('NumWorkGroups1'),src=2))
    module.add(SBranch(labelName='label_MultiGemmEnd'))
    module.add(fallback)
    return module


def specialized_prologue_n512_entry(writer, kernel, atoms):
    """Closed-form grid/SRD setup followed by the native immutable address atoms."""
    module = Module('n512 exact prologue')
    for tensor in ('A','B','MXSA','MXSB'):
        module.add(RegSet('s','sgprSrd'+tensor,writer.sgprs['Srd'+tensor]))
    reject = Label(writer.labels.getNameInc('MxoptN512SetupReject'),'')
    ready = Label(writer.labels.getNameInc('MxoptN512SetupReady'),'')
    module.add(SCmpEQU32(src0=sgpr('MxoptN512Early'),src1=1))
    module.add(SCBranchSCC0(labelName=reject.getLabelName()))
    module.add(SWaitCnt(kmcnt=0))
    with writer.allocTmpSgpr(4,alignment=2,tag='n512 closed form workgroup') as lease:
        quotient, offset = lease.idx,lease.idx+1
        mxopt.early_weight_loads.early_weight_loads_n512_workgroups(writer,module,'WorkGroup0','WorkGroup0','WorkGroup1',quotient)
        module.add(SMovB32(dst=sgpr('WorkGroup2'),src=0))
        module.add(SAndB32(dst=sgpr('ScaleStartParityMXSB'),src0=sgpr('WorkGroup1'),src1=1))
        for tensor in ('MXSA','MXSB'):
            module.add(SMovB32(dst=sgpr('Strides'+tensor),src=160 if tensor=='MXSA' and mxopt.enabled(kernel,'AIHPBLAS-5999-compact-scales') else 5120))
            module.add(SMovB32(dst=sgpr('ScaleGroupSpan'+tensor),src=160 if tensor=='MXSA' and mxopt.enabled(kernel,'AIHPBLAS-5999-compact-scales') else 5120))
        for tensor in ('A','B','MXSA','MXSB'):
            if tensor == 'A':
                module.add(SMulI32(dst=sgpr(offset),src0=sgpr('WorkGroup0'),src1=64*5120))
                limit = 64*5120
            elif tensor == 'B':
                module.add(SMulI32(dst=sgpr(offset),src0=sgpr('WorkGroup1'),src1=48*5120))
                limit = 47*5120+256
            elif tensor == 'MXSA':
                module.add(SMulI32(dst=sgpr(offset),src0=sgpr('WorkGroup0'),src1=2*5120))
                limit = 5120+256
            else:
                module.add(SMulI32(dst=sgpr(offset),src0=sgpr('WorkGroup1'),src1=48))
                module.add(SLShiftRightB32(dst=sgpr(offset),src=sgpr(offset),shiftHex=5))
                module.add(SMulI32(dst=sgpr(offset),src0=sgpr(offset),src1=5120))
                limit = 5120+256
            module.add(SAddU32(dst=sgpr('Srd'+tensor),src0=sgpr('Address'+tensor),src1=sgpr(offset)))
            module.add(SAddCU32(dst=sgpr('Srd'+tensor+'+1'),src0=sgpr('Address'+tensor+'+1'),src1=0))
            module.add(SMovB32(dst=sgpr('Srd'+tensor+'+2'),src=limit))
            if tensor in ('B','MXSB'):
                module.add(SCmpEQU32(src0=sgpr('WorkGroup1'),src1=10))
                module.add(SCSelectB32(dst=sgpr('Srd'+tensor+'+2'),src0=31*5120+256 if tensor=='B' else 256,src1=sgpr('Srd'+tensor+'+2')))
            module.add(SMovB32(dst=sgpr('Srd'+tensor+'+3'),src='Srd127_96'))
        module.add(SMovB32(dst=sgpr('GSUSumIdx'),src=0))
    if mxopt.enabled(kernel, 'prologue-trim'):
        atoms = mxopt.prologue_trim.prologue_trim_n512_entry_atoms(kernel, atoms)
    for atom in atoms:module.add(atom)
    module.add(SBranch(labelName=ready.getLabelName()))
    module.add(reject)
    writer._mxfp8GeneratedEntryModule.add(module)
    return ready
