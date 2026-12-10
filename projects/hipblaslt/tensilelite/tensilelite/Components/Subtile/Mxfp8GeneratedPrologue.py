# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Closed-form exact-shape entry, retaining native GR/LR and loop emission."""
from rocisa.code import Module, Label
from rocisa.container import sgpr, vgpr
from rocisa.instruction import (SCmpEQU32, SCmpLtU32, SCBranchSCC0, SBranch,
                               SWaitCnt, SMovB32, SMulI32, SAddU32, SAddCU32,
                               SXorB32, SOrB32, SCSelectB32, VMovB32)


def mapN128(writer,kernel,module,raw,row,token):
    from rocisa.instruction import SAndB32,SLShiftRightB32,SLShiftLeftB32
    if kernel.get('Mxfp8GenPreshuffle',False):
        module.add(SAndB32(dst=sgpr(row),src0=sgpr(raw),src1=7))
        module.add(SLShiftLeftB32(dst=sgpr(row),src=sgpr(row),shiftHex=5))
        module.add(SLShiftRightB32(dst=sgpr(token),src=sgpr(raw),shiftHex=3))
        module.add(SAddU32(dst=sgpr(row),src0=sgpr(row),src1=sgpr(token)))
        module.add(SAndB32(dst=sgpr(token),src0=sgpr(row),src1=1))
        module.add(SLShiftRightB32(dst=sgpr(row),src=sgpr(row),shiftHex=1))
    else:
        module.add(SAndB32(dst=sgpr(token),src0=sgpr(raw),src1=1))
        module.add(SLShiftRightB32(dst=sgpr(row),src=sgpr(raw),shiftHex=1))


def emitGeneratedPrologue(writer, kernel, entry, atoms, ready):
    module = Module("Mxfp8GeneratedPrologue")
    terminal = kernel.get("Mxfp8GenEpilogueTrim",False) and writer.states.postLoopStoreInNll
    mt0=kernel["MacroTile0"]
    descriptorM=kernel.get("Mxfp8GenDescriptorM",4096)
    n128=kernel.get("Mxfp8GenDescriptorN",32)==128
    groups=descriptorM//mt0*(2 if n128 else 1)
    fallback = Label(writer.labels.getNameInc('Mxfp8GeneratedReject'), '')
    rawFallback = entry.get('rawFallback', entry['ready'])
    direct = entry.get('direct', False)
    rawWg = entry['preload'] + writer.states.numSgprPreload
    for reg in ([] if direct and kernel.get('Mxfp8GenRegisterWeights',False) else [rawWg+1, rawWg+2]):
        module.add(SCmpEQU32(src0=sgpr(reg), src1=0))
        module.add(SCBranchSCC0(labelName=rawFallback.getLabelName()))
    prefetchEligibility = (direct and kernel.get('Mxfp8GenLdsRing',False)
                           and writer._plsinFusedFlagEligible(kernel))
    overlapGeometry = kernel.get('Mxfp8GenLdsRing',False)
    count = 8 if prefetchEligibility else 5
    with writer.allocTmpSgpr(count, alignment=2, tag='mxfp8GeneratedEntry') as tmp:
        available = [v for v in range(tmp.idx, tmp.idx+count) if v not in range(rawWg, rawWg+3)]
        if prefetchEligibility:
            assert len(available)==8, 'native eligibility temporaries overlap hardware workgroup inputs'
        bad, off = available[:2]
        if direct:
            if kernel.get('Mxfp8GenRegisterWeights',False):
                module.add(SOrB32(dst=sgpr(bad),src0=sgpr(rawWg+1),src1=sgpr(rawWg+2)))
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
            from rocisa.instruction import SAndB32,SLShiftRightB32
            mapN128(writer,kernel,module,rawWg,writer.sgprs['WorkGroup0'],writer.sgprs['WorkGroup1'])
        if kernel.get('Mxfp8GenKernargPreloadLoads',False):
            from .Mxfp8EarlyWeights import emitEarlyWeights
            module.add(VMovB32(dst=vgpr('Serial'),src=vgpr(0)))
            module.add(emitEarlyWeights(writer,kernel,writer.sgprs['WorkGroup0'] if n128 else rawWg))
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
        if kernel.get('Mxfp8GenCompactScales',False):
            fields.append(('StridesMXSA',40))
        if kernel.get('Mxfp8GenLdsRing',False):
            fields.append(('Alpha',0x3f800000))
        if prefetchEligibility and kernel.get('Mxfp8GenRegisterWeights',False):
            fields.append(('PostLoopFusedStore',1))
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
        if kernel.get('Mxfp8GenEntryFill',False):
            from .Mxfp8ExactGeometry import exactLdsOffset
            from .Mxfp8ScalePanels import emitScalePanels
            from rocisa.instruction import SLShiftRightB32,SMovB64
            writer._mxfp8EntrySavedWg=writer.sgprs['WorkGroup0']
            module.add(SMovB32(dst=sgpr(writer._mxfp8EntrySavedWg),src=sgpr(rawWg)))
            if mt0==16:
                module.add(SLShiftRightB32(dst=sgpr(bad),shiftHex=1,src=sgpr(writer._mxfp8EntrySavedWg)))
            else:
                if n128:
                    mapN128(writer,kernel,module,writer._mxfp8EntrySavedWg,bad,off)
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
            module.add(emitScalePanels(writer,kernel))
            module.add(SMovB64(dst=sgpr(writer.sgprs['SrdB'],2),src=sgpr(writer.sgprs['AddressB'],2)))
            if n128:
                module.add(SMulI32(dst=sgpr(off),src0=sgpr('WorkGroup1'),src1=81920))
                module.add(SAddU32(dst=sgpr(writer.sgprs['SrdB']),src0=sgpr(writer.sgprs['SrdB']),src1=sgpr(off)))
                module.add(SAddCU32(dst=sgpr(writer.sgprs['SrdB']+1),src0=sgpr(writer.sgprs['SrdB']+1),src1=0))
            module.add(SMovB32(dst=sgpr(writer.sgprs['SrdB']+2),src=80896 if n128 else 39936))
            module.add(SMovB32(dst=sgpr(writer.sgprs['SrdB']+3),src='Srd127_96'))
            if kernel.get('Mxfp8GenDescriptorM',4096)==4096 and not n128:
                module.add(SMovB32(dst=sgpr('LocalWriteBaseAddrB'),src=exactLdsOffset(writer, 'B')))
            if kernel.get("Mxfp8GenRegisterWeights",False):
                # The SMEM overlap already emitted both exact B vector addresses.
                # Restore only the cooperative scalar strip after saving raw WG.
                for i,rl in enumerate(writer.states.b.tileInfo.localSubtilesRegister):
                    for index in rl:module.add(SMovB32(dst=sgpr(index),src=i*20480))
            else:
                module.add(writer._mxfp8AcceptedGraAtom)
            writer._mxfp8EntryBModule=Module('native early interleaved window requests')
            module.add(writer._mxfp8EntryBModule)
            module.add(SMovB32(dst=sgpr(rawWg),src=sgpr(writer._mxfp8EntrySavedWg)))
        def reg(name, offset=0):
            return sgpr(writer.sgprs[name]+offset)
        module.add(VMovB32(dst=vgpr('Serial'), src=vgpr(0)))
        # Preserve the native persistent constants before SRDs reuse their SGPRs.
        for name, source in ([] if terminal else entry['consts'].items()):
            module.add(VMovB32(dst=vgpr(writer.states.persistentConstVgprs[name]), src=sgpr(source)))
        if not terminal and 'PersistentWorkGroupIndex' in getattr(writer.states, 'persistentConstVgprs', {}):
            module.add(VMovB32(dst=vgpr(writer.states.persistentConstVgprs['PersistentWorkGroupIndex']), src=sgpr(rawWg)))
        if n128:
            from rocisa.instruction import SAndB32,SLShiftRightB32
            mapN128(writer,kernel,module,rawWg,writer.sgprs['WorkGroup0'],writer.sgprs['WorkGroup1'])
        else:module.add(SMovB32(dst=reg('WorkGroup0'), src=sgpr(rawWg)))
        if overlapGeometry:
            for i,rl in enumerate(writer.states.b.tileInfo.localSubtilesRegister):
                for index in rl:module.add(SMovB32(dst=sgpr(index),src=i*20480))
        for name, value in [('WorkGroup1',0),('WorkGroup2',0),('ArgType',0),
                            ('StaggerU',0),('WGM',0x40010001),('NumWorkGroups0',descriptorM//mt0),
                            ('NumWorkGroups1',2 if n128 else 1),('StreamKLocalStart',0),('StreamKLocalEnd',5),
                            ('StridesMXSA',40 if kernel.get('Mxfp8GenCompactScales',False) else 1280),('StridesMXSB',1280)]:
            if (not terminal or name in ('WorkGroup1','WorkGroup2')) and not (n128 and name in ('WorkGroup0','WorkGroup1')):
                module.add(SMovB32(dst=reg(name), src=value))
        if not terminal:
            module.add(SMulI32(dst=reg('PersistentIterationEnd'), src0=sgpr(rawWg) if n128 else reg('WorkGroup0'), src1=5))
            module.add(SAddU32(dst=reg('PersistentIterationEnd'), src0=reg('PersistentIterationEnd'), src1=5))
            module.add(SMovB32(dst=reg('PersistentIteration'), src=reg('PersistentIterationEnd')))
        for tc, mult, records in [('A',mt0*1280,(mt0-1)*1280+256),('MXSA',40 if kernel.get('Mxfp8GenCompactScales',False) else 1280,40 if kernel.get('Mxfp8GenCompactScales',False) else 256),('B',64*1280 if n128 else 0,80896 if n128 else 39936),('MXSB',2560 if n128 else 0,2560 if n128 else 256)]:
            if kernel.get('Mxfp8GenEntryFill',False) and tc in ('B','MXSA','MXSB'):
                continue
            if tc=='A' and kernel.get('Mxfp8GenPreshuffle',False):
                records=mt0*1280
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
    from .Mxfp8ScalePanels import hasAPanel
    if hasAPanel(kernel) and not kernel.get("Mxfp8GenEntryFill",False):
        from .Mxfp8ScalePanels import emitScalePanels, emitPanelReadBases
        module.add(emitScalePanels(writer,kernel))
    for atom in ([] if overlapGeometry else atoms):
        if kernel.get("Mxfp8GenEntryFill",False) and atom is writer._mxfp8EntryGraAtom:
            continue
        module.add(atom)

    if kernel.get("Mxfp8GenEntryFill",False):
        from .SubtileGREmit import _grComputeSubtileOffsets_legacy
        # Hardware WG input and the native B strip offset share a slot.
        # The saved WG has now been consumed; restore the native strip offset.
        _grComputeSubtileOffsets_legacy(writer,module,writer.states.b.tileInfo)
    if hasAPanel(kernel):
        from .Mxfp8ScalePanels import emitPanelReadBases
        module.add(emitPanelReadBases(writer))
    if kernel.get('Mxfp8GenLdsRing',False) and not terminal:
        module.add(SMovB32(dst=sgpr('LoopCounterL'),src=5))
        module.add(SMovB32(dst=sgpr('OrigLoopCounter'),src=5))
    module.add(SBranch(labelName=ready.getLabelName()))
    module.add(fallback)
    if kernel.get('Mxfp8GenKernargPreloadLoads',False):
        module.add(SWaitCnt(vlcnt=0))
        module.add(SMovB32(dst=sgpr('Mxfp8EarlyA'),src=0))
    module.add(SBranch(labelName=entry['ready'].getLabelName()))
    return module


def foldOptionalPointers(writer,kernel,module,bad,extSav,extBias):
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
