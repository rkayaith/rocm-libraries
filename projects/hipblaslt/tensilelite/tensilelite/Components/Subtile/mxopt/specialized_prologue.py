# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native specialized-prologue emission hooks."""

from tensilelite.Components.Subtile import mxopt
from rocisa.code import Module, Label
from rocisa.container import sgpr, vgpr
from rocisa.instruction import SCmpEQU32, SCmpLtU32, SCBranchSCC0, SBranch, SWaitCnt, SMovB32, SMulI32, SAddU32, SAddCU32, SXorB32, SOrB32, SCSelectB32, VMovB32


def specialized_prologue_build_entry_dispatch(_lraModule, _lraScaleModule, _lraSwapModule, kernel, module, mxfp8GeneratedAtoms, self):
    from tensilelite.KernelWriter import Label
    from tensilelite.Components.Subtile.mxopt.specialized_prologue import specialized_prologue_build_specialized_entry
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
    from tensilelite.KernelWriterAssembly import Label, Module
    self._mxfp8GeneratedDirectEntry = Module("Mxfp8 native preload entry")
    self._mxfp8GeneratedDirectFallback = Label(self.labels.getNameInc("Mxfp8NativePreloadFallback"), "")
    moduleArgs.add(self._mxfp8GeneratedDirectEntry)
    moduleArgs.add(self._mxfp8GeneratedDirectFallback)

def specialized_prologue_capture_direct_entry_arguments(preloadLoads, preloadMoves, self):
    from tensilelite.KernelWriterAssembly import deepcopy
    self._mxfp8GeneratedEntryModule = self._mxfp8GeneratedDirectEntry
    self._mxfp8GeneratedEntryArgs.update(direct=True,
        loads=deepcopy(preloadLoads), moves=deepcopy(preloadMoves),
        rawFallback=self._mxfp8GeneratedDirectFallback,
        commonBytes=self.states.userArgsInfo.commonArgsSize)

def specialized_prologue_check_optional_pointers(bad, extBias, extSav, kernel, m, self):
    from tensilelite.Components.Subtile.mxopt.specialized_prologue import specialized_prologue_fold_optional_pointers
    specialized_prologue_fold_optional_pointers(self,kernel,m,bad,extSav,extBias)

def specialized_prologue_capture_entry_arguments(kernel, moduleArgs, perloadLabelLoadEnd, preloadLoads, preloadMoves, preloadSgprStartIdx, self, sgprArgType, sgprNumsOfGemm):
    from tensilelite.KernelWriterAssembly import Module
    self._mxfp8GeneratedEntryModule = Module("Mxfp8 generated entry placeholder")
    self._mxfp8GeneratedEntryArgs = dict(preload=preloadSgprStartIdx,
        argType=sgprArgType, gemms=sgprNumsOfGemm, ready=perloadLabelLoadEnd,
        consts={n:self.sgprs[n] for n in self.persistentConstVgprNames(kernel) if n in self.sgprs})
    if mxopt.enabled(
        kernel,
        'specialized-prologue',
    ) and mxopt.variant(
        kernel,
        'specialized-prologue',
    ) != 'geometry': mxopt.specialized_prologue.specialized_prologue_capture_direct_entry_arguments(
            preloadLoads,
            preloadMoves,
            self,
        )
    else:
      moduleArgs.add(self._mxfp8GeneratedEntryModule)


def specialized_prologue_map_n128(writer,kernel,module,raw,row,token):
    from rocisa.instruction import SAndB32,SLShiftRightB32,SLShiftLeftB32
    if mxopt.enabled(
        kernel,
        'AIHPBLAS-5998-preshuffle',
    ): mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_map_n128_weight_rows(
            SAndB32,
            SLShiftLeftB32,
            SLShiftRightB32,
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
    n128=kernel.get("MxDescriptorN",32)==128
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
                                    (entry['preload']+7,1280)]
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
            specialized_prologue_map_n128(writer,kernel,module,rawWg,writer.sgprs['WorkGroup0'],writer.sgprs['WorkGroup1'])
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
                  ('SizeI', descriptorM), ('SizeJ', 128 if n128 else 32), ('SizeK', 1), ('SizesSum', 1280),
                  ('StrideA0I', 1280), ('StrideB1J', 1280), ('StrideD1J', descriptorM)]
        if direct:
            fields = fields[-3:]
        if mxopt.enabled(kernel, 'AIHPBLAS-5999-compact-scales'):
            mxopt.aihpblas_5999_compact_scales.aihpblas_5999_compact_scales_require_scale_stride(fields)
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
            specialized_prologue_map_n128(writer,kernel,module,rawWg,writer.sgprs['WorkGroup0'],writer.sgprs['WorkGroup1'])
        else:module.add(SMovB32(dst=reg('WorkGroup0'), src=sgpr(rawWg)))
        if overlapGeometry:
            for i,rl in enumerate(writer.states.b.tileInfo.localSubtilesRegister):
                for index in rl:module.add(SMovB32(dst=sgpr(index),src=i*20480))
        for name, value in [('WorkGroup1',0),('WorkGroup2',0),('ArgType',0),
                            ('StaggerU',0),('WGM',0x40010001),('NumWorkGroups0',descriptorM//mt0),
                            ('NumWorkGroups1',2 if n128 else 1),('StreamKLocalStart',0),('StreamKLocalEnd',5),
                            ('StridesMXSA',40 if mxopt.enabled(
                                kernel,
                                'AIHPBLAS-5999-compact-scales',
                            ) else 1280),('StridesMXSB',1280)]:
            if (not terminal or name in ('WorkGroup1','WorkGroup2')) and not (n128 and name in ('WorkGroup0','WorkGroup1')):
                module.add(SMovB32(dst=reg(name), src=value))
        if not terminal:
            module.add(SMulI32(dst=reg('PersistentIterationEnd'), src0=sgpr(rawWg) if n128 else reg('WorkGroup0'), src1=5))
            module.add(SAddU32(dst=reg('PersistentIterationEnd'), src0=reg('PersistentIterationEnd'), src1=5))
            module.add(SMovB32(dst=reg('PersistentIteration'), src=reg('PersistentIterationEnd')))
        for tc, mult, records in [('A',mt0*1280,(mt0-1)*1280+256),('MXSA',40 if mxopt.enabled(
                kernel,
                'AIHPBLAS-5999-compact-scales',
            ) else 1280,40 if mxopt.enabled(
                kernel,
                'AIHPBLAS-5999-compact-scales',
            ) else 256),('B',64*1280 if n128 else 0,80896 if n128 else 39936),('MXSB',2560 if n128 else 0,2560 if n128 else 256)]:
            if mxopt.enabled(kernel, 'entry-fill') and tc in ('B', 'MXSA', 'MXSB'):
                continue
            if tc == 'A' and mxopt.enabled(kernel, 'AIHPBLAS-5998-preshuffle'):
                records = mxopt.aihpblas_5998_preshuffle.aihpblas_5998_preshuffle_weight_panel_records(mt0)
            if tc=='MXSA' and mt0==16:
                from rocisa.instruction import SLShiftRightB32
                module.add(SLShiftRightB32(dst=sgpr(off),shiftHex=1,src=reg('WorkGroup0')))
                module.add(SMulI32(dst=sgpr(off),src0=sgpr(off),src1=mult))
            else:
                module.add(SMulI32(dst=sgpr(off), src0=reg('WorkGroup1' if n128 and tc in ('B','MXSB') else 'WorkGroup0'), src1=mult))
            module.add(SAddU32(dst=reg('Srd'+tc), src0=reg('Address'+tc), src1=sgpr(off)))
            module.add(SAddCU32(dst=reg('Srd'+tc,1), src0=reg('Address'+tc,1), src1=0))
            module.add(SMovB32(dst=reg('Srd'+tc,2), src=records))
            module.add(SMovB32(dst=reg('Srd'+tc,3), src='Srd127_96'))
    from tensilelite.Components.Subtile.mxopt.common import common_has_a_panel
    if common_has_a_panel(kernel) and not mxopt.enabled(kernel, "entry-fill"):
        from tensilelite.Components.Subtile.mxopt.common import common_build_scale_panels
        module.add(common_build_scale_panels(writer,kernel))
    for atom in ([] if overlapGeometry else atoms):
        if mxopt.enabled(kernel, 'entry-fill') and atom is writer._mxfp8EntryGraAtom:
            continue
        module.add(atom)

    if mxopt.enabled(kernel, 'entry-fill'):
        mxopt.entry_fill.entry_fill_restore_activation_strip_offset(module, writer)
    if common_has_a_panel(kernel):
                module.add(specialized_prologue_build_panel_read_bases(writer))
    if mxopt.enabled(kernel, 'lds-ring') and (not terminal):
        mxopt.lds_ring.lds_ring_set_fixed_k_counters(module)
    module.add(SBranch(labelName=ready.getLabelName()))
    module.add(fallback)
    if mxopt.enabled(kernel, 'kernarg-preload-loads'):
        mxopt.kernarg_preload_loads.kernarg_preload_loads_drain_early_loads(module)
    module.add(SBranch(labelName=entry['ready'].getLabelName()))
    return module

def specialized_prologue_fold_optional_pointers(writer,kernel,module,bad,extSav,extBias):
    """Issue native SAV/bias/scalar-scale eligibility reads together; keep generic ABI routing."""
    from rocisa.instruction import SCBranchSCC1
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
    from rocisa.code import Module
    from rocisa.container import vgpr
    from rocisa.instruction import VAndB32, VLShiftRightB32, VLShiftLeftB32, VAddU32
    from .common import common_lds_offset
    module=Module('Mxfp8 native panel LR bases')
    ti=writer.states.mxsa.tileInfo
    v=ti.sharedVgprLROffset[0]
    module.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr('Serial')))
    module.add(VLShiftRightB32(dst=vgpr(v),shiftHex=4,src=vgpr(v)))
    if (writer.states.kernel.get('MxDescriptorM',4096)==8192 or writer.states.kernel.get('MxDescriptorN',32)==128):
        wave=writer.vgprPool.checkOut(1,tag='mxfp8PanelLRWave')
        module.add(VLShiftRightB32(dst=vgpr(wave),shiftHex=6,src=vgpr('Serial')))
        module.add(VLShiftLeftB32(dst=vgpr(wave),shiftHex=8,src=vgpr(wave)))
        module.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(wave)))
        module.add(VLShiftLeftB32(dst=vgpr(wave),shiftHex=3,src=vgpr(wave)))
        if (mxopt.enabled(writer.states.kernel, 'scale-preload')
            and writer.states.kernel.get('MxDescriptorN', 32) == 32
        ):
            mxopt.scale_preload.scale_preload_add_scale_wave_offset(module, wave, writer)
        writer.vgprPool.checkIn(wave)
    module.add(VAddU32(dst=vgpr(v),src0=common_lds_offset(writer, 'MXSA'),src1=vgpr(v)))
    if mxopt.enabled(writer.states.kernel, 'aligned-scale-reads'):
        mxopt.aligned_scale_reads.aligned_scale_reads_hoist_scale_address_and_shift(module, v, writer)
    return module


def specialized_prologue_can_create_direct_entry(kernel):
    """Select the create direct entry path."""
    return mxopt.variant(kernel, 'specialized-prologue') != 'geometry'


def specialized_prologue_can_check_optional_pointers(kernel):
    """Select the check optional pointers path."""
    return kernel['ProblemType']['UseScaleAlphaVec'] and kernel['ProblemType']['UseBias']


def specialized_prologue_can_assign_derived_parameters(printRejectionReason, state):
    """Select the assign derived parameters path."""
    return mxopt.common.common_reject_unsupported_exact_geometry(printRejectionReason, state)
