# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Closed-form exact-shape entry, retaining native GR/LR and loop emission."""
from rocisa.code import Module, Label
from rocisa.container import sgpr, vgpr
from rocisa.instruction import (SCmpEQU32, SCmpLtU32, SCBranchSCC0, SBranch,
                               SWaitCnt, SMovB32, SMulI32, SAddU32, SAddCU32,
                               SXorB32, SOrB32, VMovB32)


def emitGeneratedPrologue(writer, kernel, entry, atoms, ready):
    module = Module("Mxfp8GeneratedPrologue")
    fallback = Label(writer.labels.getNameInc('Mxfp8GeneratedReject'), '')
    rawFallback = entry['ready']
    rawWg = entry['preload'] + writer.states.numSgprPreload
    for reg in [rawWg+1, rawWg+2]:
        module.add(SCmpEQU32(src0=sgpr(reg), src1=0))
        module.add(SCBranchSCC0(labelName=rawFallback.getLabelName()))
    with writer.allocTmpSgpr(5, tag='mxfp8GeneratedEntry') as tmp:
        available = [v for v in range(tmp.idx, tmp.idx+5) if v not in range(rawWg, rawWg+3)]
        bad, off = available[:2]
        module.add(SWaitCnt(kmcnt=0))
        module.add(SMovB32(dst=sgpr(bad), src=0))
        fields = [(entry['argType'], 0), (entry['gemms'], 1),
                  (entry['preload']+2, 0x40010001), (entry['preload']+3, 128),
                  ('SizeI', 4096), ('SizeJ', 32), ('SizeK', 1), ('SizesSum', 1280),
                  ('StrideA0I', 1280), ('StrideB1J', 1280), ('StrideD1J', 4096)]
        aliases = {'SizeI': ('SizesFree',0), 'SizeJ': ('SizesFree',1), 'SizeK': ('SizesFree',2),
                   'StrideA0I': ('StridesA',0), 'StrideB1J': ('StridesB',0), 'StrideD1J': ('StridesD',0)}
        for name, value in fields:
            key, delta = aliases.get(name, (name,0))
            reg = writer.sgprs[key]+delta if isinstance(name, str) else name
            module.add(SXorB32(dst=sgpr(off), src0=sgpr(reg), src1=value))
            module.add(SOrB32(dst=sgpr(bad), src0=sgpr(bad), src1=sgpr(off)))
        module.add(SCmpEQU32(src0=sgpr(bad), src1=0))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
        module.add(SCmpLtU32(src0=sgpr(rawWg), src1=128))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
        def reg(name, offset=0):
            return sgpr(writer.sgprs[name]+offset)
        module.add(VMovB32(dst=vgpr('Serial'), src=vgpr(0)))
        # Preserve the native persistent constants before SRDs reuse their SGPRs.
        for name, source in entry['consts'].items():
            module.add(VMovB32(dst=vgpr(writer.states.persistentConstVgprs[name]), src=sgpr(source)))
        if 'PersistentWorkGroupIndex' in getattr(writer.states, 'persistentConstVgprs', {}):
            module.add(VMovB32(dst=vgpr(writer.states.persistentConstVgprs['PersistentWorkGroupIndex']), src=sgpr(rawWg)))
        module.add(SMovB32(dst=reg('WorkGroup0'), src=sgpr(rawWg)))
        for name, value in [('WorkGroup1',0),('WorkGroup2',0),('ArgType',0),
                            ('StaggerU',0),('WGM',0x40010001),('NumWorkGroups0',128),
                            ('NumWorkGroups1',1),('StreamKLocalStart',0),('StreamKLocalEnd',5),
                            ('StridesMXSA',1280),('StridesMXSB',1280)]:
            module.add(SMovB32(dst=reg(name), src=value))
        module.add(SMulI32(dst=reg('PersistentIterationEnd'), src0=reg('WorkGroup0'), src1=5))
        module.add(SAddU32(dst=reg('PersistentIterationEnd'), src0=reg('PersistentIterationEnd'), src1=5))
        module.add(SMovB32(dst=reg('PersistentIteration'), src=reg('PersistentIterationEnd')))
        for tc, mult, records in [('A',40960,39936),('MXSA',1280,256),('B',0,39936),('MXSB',0,256)]:
            module.add(SMulI32(dst=sgpr(off), src0=reg('WorkGroup0'), src1=mult))
            module.add(SAddU32(dst=reg('Srd'+tc), src0=reg('Address'+tc), src1=sgpr(off)))
            module.add(SAddCU32(dst=reg('Srd'+tc,1), src0=reg('Address'+tc,1), src1=0))
            module.add(SMovB32(dst=reg('Srd'+tc,2), src=records))
            module.add(SMovB32(dst=reg('Srd'+tc,3), src='Srd127_96'))
    for atom in atoms:
        module.add(atom)
    module.add(SBranch(labelName=ready.getLabelName()))
    module.add(fallback)
    module.add(SBranch(labelName=entry['ready'].getLabelName()))
    return module
