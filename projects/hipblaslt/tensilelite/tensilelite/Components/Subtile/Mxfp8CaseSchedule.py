# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Exact gfx950 descriptor 4096x32x1280 emission experiment.

The caller and Solution gate own the ABI. A uses the host COL16_4R16
weight layout; B and both scales retain the normal swizzled-LDS contract.
This emits instruction objects before the ordinary scheduler's fallback.
"""
from rocisa.code import Module, Label
from rocisa.container import vgpr, sgpr, accvgpr, mgpr, MUBUFModifiers, DSModifiers, VOP3PModifiers
from rocisa.enum import InstType
from rocisa.instruction import (
    BufferLoadB128, BufferLoadB32, DSLoadB128, DSLoadB64, DSLoadB32, MXMFMAInstruction,
    SAddU32, SAddCU32, SMovB32, SLShiftLeftB32, SLShiftRightB32, SCmpEQU32, SEndpgm,
    SCBranchSCC0, SBranch, SWaitCnt, SBarrier, SNop,
    VAndB32, VLShiftRightB32, VLShiftLeftB32, VMulLOU32,
    VAddU32, VMovB32, VAccvgprWrite, VPermB32, VXorB32, VReadfirstlaneB32,
    SMovB64, SMulI32, SCmpLtU32, SCmpEQU64, SXorB32, SOrB32,
)


def emitCaseSchedule(writer, kernel, end, entry=None):
    module = Module("MXFP8 preshuffle-to-registers five-tile schedule")
    fallback = Label(writer.labels.getNameInc("Mxfp8CaseFallback"), "")
    # This experiment serves one full tile per workgroup. The dispatch
    # predicates also pin dimensions/strides; the normal path retains its
    # original instructions for other StreamK work assignments.
    for field, value in ([] if entry else [("LoopCounterL", 5), ("StreamKLocalStart", 0), ("StreamKLocalEnd", 5)]):
        module.add(SCmpEQU32(src0=sgpr(field), src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    tiB = writer.states.b.tileInfo
    tiSA, tiSB = writer.states.mxsa.tileInfo, writer.states.mxsb.tileInfo
    dtiles = writer.states.d.tileInfo.vgprTiles
    stageBytes = kernel["_Mxfp8GenStageBytes"]
    allCu = kernel.get("Mxfp8GenAllCuTile",False)
    gridTiles = 256 if allCu else 128
    rowsPerWg = 16 if allCu else 32
    retune = kernel.get("Mxfp8GenEntryRetune",False)
    activationLookahead = kernel.get("Mxfp8GenActivationLookahead",False)
    crossPrefetch = kernel.get("Mxfp8GenCrossTileLdsPrefetch",False)
    entryFill = kernel.get("Mxfp8GenEntryFill",False)
    epilogueTrim = kernel.get("Mxfp8GenEpilogueTrim",False)
    scalePreload = kernel.get("Mxfp8GenScalePreload",False)
    compact = kernel.get("Mxfp8GenCompactScales",False)
    kernargEarly = bool(entry and entry.get("direct",False) and kernel.get("Mxfp8GenKernargPreloadLoads",False))
    # Separate A SRD: normal SrdA aliases the deferred StreamK arguments,
    # which the entry guard still needs after early loads have issued.
    earlyA = writer.sgprPool.checkOutAligned(4,4,tag="mxfp8EarlyRingA") if kernargEarly else None
    def srd(tc, offset=0, size=1):
        # SRD aliases are declared by the ordinary preloop after the early
        # entry. Resolve through the generator's allocation, not forward .set.
        if tc == "A" and earlyA is not None:
            return sgpr(earlyA+offset,size)
        name = "Srd"+tc
        return sgpr(writer.sgprs[name]+offset, size) if entry else sgpr(name+("+%u"%offset if offset else ""),size)

    ring = kernel.get("Mxfp8GenLdsRing", False)
    trim = kernel.get("Mxfp8GenPrologueTrim", False)
    lrPrefetch = kernel.get("Mxfp8GenLdsReadPrefetch", False)
    # All live operand/register leases come from the writer's pools. No
    # assumption about the baseline allocator's numerical assignment.
    weights = writer.vgprPool.checkOutAligned(80, 4, tag="mxfp8CaseWeights")
    # The generic scheduler's B tile leases stay live through this arm;
    # reuse them rather than renting a third activation operand buffer.
    operands = writer._mxfp8CaseBBase if lrPrefetch else writer.vgprPool.checkOutAligned(32, 4, tag="mxfp8CaseActivations")
    alt = writer.vgprPool.checkOutAligned(35 if compact else 34, 4, tag="mxfp8CaseAlternateLR") if lrPrefetch else None
    cRegs = writer.vgprPool.checkOutAligned(4,2,tag="mxfp8CompactPanel") if compact else None
    bRole1 = writer.vgprPool.checkOut(1,tag="mxfp8AllCuBRole1") if allCu else None
    scratch = writer.vgprPool.checkOut(17 if entry else 9, tag="mxfp8CaseAddresses")
    aAddr, lane, tmp = scratch, scratch+1, scratch+2
    bases = [scratch+3+i for i in range(4)]
    scaleA, scaleB = scratch+7, scratch+8
    with writer.allocTmpSgpr(2, tag="mxfp8CaseStage") as st:
        stage, base = st.idx, st.idx+1
        def setupWeights():
            module.add(VLShiftRightB32(dst=vgpr(aAddr), shiftHex=6, src=vgpr("Serial")))
            if entry and trim:
                module.add(SMovB32(dst=sgpr(stage), src=20480))
            else:
                module.add(SLShiftLeftB32(dst=sgpr(stage), shiftHex=4, src=sgpr("StrideA0I")))
            module.add(VMulLOU32(dst=vgpr(aAddr), src0=sgpr(stage), src1=vgpr(aAddr)))
            module.add(VAndB32(dst=vgpr(lane), src0=63, src1=vgpr("Serial")))
            module.add(VLShiftRightB32(dst=vgpr(tmp), shiftHex=4, src=vgpr(lane)))
            module.add(VLShiftLeftB32(dst=vgpr(tmp), shiftHex=8, src=vgpr(tmp)))
            module.add(VAndB32(dst=vgpr(lane), src0=15, src1=vgpr(lane)))
            module.add(VLShiftLeftB32(dst=vgpr(lane), shiftHex=4, src=vgpr(lane)))
            module.add(VAddU32(dst=vgpr(aAddr), src0=vgpr(aAddr), src1=vgpr(lane)))
            module.add(VAddU32(dst=vgpr(aAddr), src0=vgpr(aAddr), src1=vgpr(tmp)))

        def advance(tc, amount):
            module.add(SAddU32(dst=srd(tc), src0=srd(tc), src1=amount))
            module.add(SAddCU32(dst=srd(tc,1), src0=srd(tc,1), src1=0))

        def weightLoad(tile):
            module.addComment0("COL16_4R16 weight tile %u" % tile)
            for i in range(4):
                module.add(BufferLoadB128(dst=vgpr(weights+16*tile+4*i, 4),
                    vaddr=vgpr(aAddr), saddr=srd("A",size=4), soffset=0,
                    mubuf=MUBUFModifiers(offen=True, offset12=1024*i, nt=True)))
            advance("A", 4096)

        rawFallback = None
        if entry and entry.get("direct", False):
            rawFallback = Label(writer.labels.getNameInc("Mxfp8PreloadFallback"), "")
            pre = entry["preload"]
            # The pool may reuse incoming Y/Z system SGPRs as scratch. Check
            # them before any temporary scalar writes; X remains WorkGroup0.
            rawWg = pre + writer.states.numSgprPreload
            for reg in [rawWg+1,rawWg+2]:
                module.add(SCmpEQU32(src0=sgpr(reg),src1=0))
                module.add(SCBranchSCC0(labelName=rawFallback.getLabelName()))
            # Combine exact word predicates before branching. None of these
            # checks needs SCC independently; one nonzero word rejects the arm.
            module.add(SMovB32(dst=sgpr(base), src=0))
            for reg, value in [(pre,1),(pre+4,4096),(pre+5,32),(pre+6,1),(pre+7,1280),(pre+2,0x40010001),(pre+3,gridTiles)]:
                module.add(SXorB32(dst=sgpr(stage), src0=sgpr(reg), src1=value))
                module.add(SOrB32(dst=sgpr(base), src0=sgpr(base), src1=sgpr(stage)))
            module.add(SCmpEQU32(src0=sgpr(base), src1=0))
            module.add(SCBranchSCC0(labelName=rawFallback.getLabelName()))
            if kernargEarly:
                rawWg = pre + writer.states.numSgprPreload
                module.add(SCmpLtU32(src0=sgpr(rawWg),src1=gridTiles))
                module.add(SCBranchSCC0(labelName=rawFallback.getLabelName()))
            module.add(SAddU32(dst=sgpr("KernArgAddress"), src0=sgpr("KernArgAddress"), src1=entry["commonBytes"]))
            module.add(SAddCU32(dst=sgpr("KernArgAddress+1"), src0=sgpr("KernArgAddress+1"), src1=0))
            module.add(entry["loads"])
            module.add(entry["moves"])
            module.add(SMovB32(dst=sgpr(entry["argType"]), src=0))
            module.add(SMovB32(dst=sgpr(entry["gemms"]), src=1))
        if entry:
            module.add(VMovB32(dst=vgpr("Serial"), src=vgpr(0)))
            bgr, sgr, blr0, blr1, slrA, slrB, sel, wave = [scratch+9+i for i in range(8)]
            mathScratch = scaleB if trim else aAddr
            laneSetup = Module("case per-lane GR/LR addresses")
            savedModule = module
            module = laneSetup
            # Per-lane work is independent of deferred SMEM argument loads.
            module.add(VLShiftRightB32(dst=vgpr(wave), shiftHex=6, src=vgpr("Serial")))
            module.add(VAndB32(dst=vgpr(lane), src0=63, src1=vgpr("Serial")))
            module.add(VLShiftRightB32(dst=vgpr(tmp), shiftHex=3, src=vgpr(lane)))
            module.add(VLShiftLeftB32(dst=vgpr(bgr), shiftHex=3, src=vgpr(wave)))
            module.add(VAddU32(dst=vgpr(bgr), src0=vgpr(bgr), src1=vgpr(tmp)))
            module.add(SMovB32(dst=sgpr(stage), src=1280))
            module.add(VMulLOU32(dst=vgpr(bgr), src0=sgpr(stage), src1=vgpr(bgr)))
            module.add(VAndB32(dst=vgpr(mathScratch), src0=7, src1=vgpr(lane)))
            module.add(VLShiftRightB32(dst=vgpr(tmp), shiftHex=4, src=vgpr(lane)))
            module.add(VAndB32(dst=vgpr(tmp), src0=1, src1=vgpr(tmp)))
            module.add(VLShiftLeftB32(dst=vgpr(tmp), shiftHex=2, src=vgpr(tmp)))
            module.add(VXorB32(dst=vgpr(mathScratch), src0=vgpr(mathScratch), src1=vgpr(tmp)))
            module.add(VAndB32(dst=vgpr(tmp), src0=3, src1=vgpr(mathScratch)))
            module.add(VLShiftLeftB32(dst=vgpr(baseS := bases[0]), shiftHex=1, src=vgpr(wave)))
            module.add(VAddU32(dst=vgpr(tmp), src0=vgpr(tmp), src1=vgpr(baseS)))
            module.add(VAndB32(dst=vgpr(tmp), src0=3, src1=vgpr(tmp)))
            module.add(VAndB32(dst=vgpr(mathScratch), src0=4, src1=vgpr(mathScratch)))
            module.add(VAddU32(dst=vgpr(mathScratch), src0=vgpr(mathScratch), src1=vgpr(tmp)))
            module.add(VLShiftLeftB32(dst=vgpr(mathScratch), shiftHex=4, src=vgpr(mathScratch)))
            module.add(VAddU32(dst=vgpr(bgr), src0=vgpr(bgr), src1=vgpr(mathScratch)))
            module.add(VLShiftRightB32(dst=vgpr(sgr), shiftHex=4, src=vgpr("Serial")))
            module.add(VMulLOU32(dst=vgpr(sgr), src0=sgpr(stage), src1=vgpr(sgr)))
            module.add(VAndB32(dst=vgpr(tmp), src0=15, src1=vgpr("Serial")))
            module.add(VLShiftLeftB32(dst=vgpr(tmp), shiftHex=4, src=vgpr(tmp)))
            module.add(VAddU32(dst=vgpr(sgr), src0=vgpr(sgr), src1=vgpr(tmp)))
            module.add(VAndB32(dst=vgpr(lane), src0=15, src1=vgpr("Serial")))
            module.add(VLShiftLeftB32(dst=vgpr(blr0), shiftHex=7, src=vgpr(lane)))
            module.add(VLShiftRightB32(dst=vgpr(tmp), shiftHex=3, src=vgpr(lane)))
            module.add(VLShiftLeftB32(dst=vgpr(tmp), shiftHex=1, src=vgpr(tmp)))
            module.add(VAndB32(dst=vgpr(mathScratch), src0=63, src1=vgpr("Serial")))
            module.add(VLShiftRightB32(dst=vgpr(mathScratch), shiftHex=4, src=vgpr(mathScratch)))
            module.add(VAddU32(dst=vgpr(tmp), src0=vgpr(tmp), src1=vgpr(mathScratch)))
            module.add(VAndB32(dst=vgpr(tmp), src0=3, src1=vgpr(tmp)))
            module.add(VLShiftRightB32(dst=vgpr(lane), shiftHex=1, src=vgpr(lane)))
            module.add(VAndB32(dst=vgpr(lane), src0=1, src1=vgpr(lane)))
            module.add(VLShiftLeftB32(dst=vgpr(lane), shiftHex=2, src=vgpr(lane)))
            module.add(VAddU32(dst=vgpr(tmp), src0=vgpr(tmp), src1=vgpr(lane)))
            module.add(VLShiftLeftB32(dst=vgpr(tmp), shiftHex=4, src=vgpr(tmp)))
            module.add(VAddU32(dst=vgpr(blr0), src0=vgpr(blr0), src1=vgpr(tmp)))
            module.add(SMovB32(dst=sgpr(stage), src=writer.ldsStartOffsetB))
            module.add(VAddU32(dst=vgpr(blr0), src0=sgpr(stage), src1=vgpr(blr0)))
            module.add(VXorB32(dst=vgpr(blr1), src0=64, src1=vgpr(blr0)))
            module.add(VAndB32(dst=vgpr(tmp), src0=63, src1=vgpr("Serial")))
            module.add(VLShiftLeftB32(dst=vgpr(tmp), shiftHex=2, src=vgpr(tmp)))
            for dst, offset in [(slrA,writer.ldsStartOffsetMXSA),(slrB,writer.ldsStartOffsetMXSB)]:
                module.add(SMovB32(dst=sgpr(stage), src=offset))
                module.add(VAddU32(dst=vgpr(dst), src0=sgpr(stage), src1=vgpr(tmp)))
            module.add(SMovB32(dst=sgpr(stage), src=0x3010301))
            module.add(VMulLOU32(dst=vgpr(sel), src0=sgpr(stage), src1=vgpr(wave)))
            module.add(SMovB32(dst=sgpr(stage), src=0x3020100))
            module.add(VAddU32(dst=vgpr(sel), src0=sgpr(stage), src1=vgpr(sel)))
            module.add(VLShiftLeftB32(dst=vgpr(tmp), shiftHex=10, src=vgpr(wave)))
            module.add(SNop(waitState=1))
            module.add(VReadfirstlaneB32(dst=sgpr(base), src=vgpr(tmp)))
            for tc, offset in [("B",writer.ldsStartOffsetB),("MXSA",writer.ldsStartOffsetMXSA),("MXSB",writer.ldsStartOffsetMXSB)]:
                module.add(SAddU32(dst=sgpr("LocalWriteBaseAddr"+tc), src0=sgpr(base), src1=offset))
            module = savedModule
            if trim:
                setupWeights()
            else:
                module.add(laneSetup)
            if kernargEarly:
                rawWg = entry["preload"] + writer.states.numSgprPreload
                module.add(SMovB32(dst=sgpr("WorkGroup0"),src=sgpr(rawWg)))
                module.add(SMulI32(dst=sgpr(stage),src0=sgpr(rawWg),src1=rowsPerWg*1280))
                module.add(SAddU32(dst=srd("A"),src0=sgpr("AddressA"),src1=sgpr(stage)))
                module.add(SAddCU32(dst=srd("A",1),src0=sgpr("AddressA+1"),src1=0))
                module.add(SMovB32(dst=srd("A",2),src=rowsPerWg*1280))
                module.add(SMovB32(dst=srd("A",3),src="Srd127_96"))
                module.add(SNop(waitState=4,comment="early preshuffled A SRD"))
                for tile in range(2 if retune else 3):
                    weightLoad(tile)
                module.add(laneSetup)
            module.add(SWaitCnt(kmcnt=0))
            pre = entry["preload"]
            rawWg = pre + writer.states.numSgprPreload
            module.add(SMovB32(dst=sgpr(base), src=0))
            # Direct-entry preload copies already establish dimensions and the
            # common header. The deferred loads supply independent strides,
            # alpha/beta, and StreamK ownership; retain those checks.
            fields = [("StrideA0I",1280),("StrideB1J",1280),("StrideD1J",4096),("Beta",0),("Alpha",0x3f800000)]
            if not entry.get("direct", False):
                fields += [(entry["argType"],0),(entry["gemms"],1),(pre+2,0x40010001),(pre+3,gridTiles),("SizeI",4096),("SizeJ",32),("SizesSum",1280)]
            fields += [(entry["sk"][n],v) for n,v in [("ItersPerTile",5),("SKItersPerWG",5),("skGrid",gridTiles)]]
            for reg, value in fields:
                module.add(SXorB32(dst=sgpr(stage), src0=sgpr(reg), src1=value))
                module.add(SOrB32(dst=sgpr(base), src0=sgpr(base), src1=sgpr(stage)))
            module.add(SCmpEQU32(src0=sgpr(base), src1=0))
            module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
            module.add(SCmpLtU32(src0=sgpr(rawWg), src1=gridTiles))
            module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
            with writer.allocTmpSgpr(8, alignment=2, tag="mxfp8EntryEpilogueArgs") as ptr:
                module.add(writer.argLoader.loadKernArg(ptr.idx, "KernArgAddress", sgprOffset=hex(writer.argLoader.getOffset()), dword=8))
                module.add(SWaitCnt(kmcnt=0))
                module.add(SMovB32(dst=sgpr(base), src=0))
                for i in range(8):
                    module.add(SOrB32(dst=sgpr(base), src0=sgpr(base), src1=sgpr(ptr.idx+i)))
                module.add(SCmpEQU32(src0=sgpr(base), src1=0))
                module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
            module.add(SMovB32(dst=sgpr("WorkGroup0"), src=sgpr(rawWg)))
            for n,v in [("WorkGroup1",0),("WorkGroup2",0),("ArgType",0),("StreamKLocalStart",0),("StreamKLocalEnd",5),("LoopCounterL",5)]:
                module.add(SMovB32(dst=sgpr(n), src=v))
            for tc, mult, records in [("A",rowsPerWg*1280,0x10000000),("B",0,39936),("MXSA",1280,256),("MXSB",0,256)]:
                if tc == "A" and kernargEarly:
                    continue
                if tc == "MXSA" and compact:
                    mult, records = 40, 40
                if tc == "MXSB" and scalePreload:
                    records = 1280
                if tc == "MXSA" and allCu:
                    module.add(SLShiftRightB32(dst=sgpr(stage),src=sgpr("WorkGroup0"),shiftHex=1))
                    module.add(SMulI32(dst=sgpr(stage),src0=sgpr(stage),src1=mult))
                else:
                    module.add(SMulI32(dst=sgpr(stage), src0=sgpr("WorkGroup0"), src1=mult))
                module.add(SAddU32(dst=srd(tc), src0=sgpr("Address"+tc), src1=sgpr(stage)))
                module.add(SAddCU32(dst=srd(tc,1), src0=sgpr("Address"+tc+"+1"), src1=0))
                module.add(SMovB32(dst=srd(tc,2), src=records))
                module.add(SMovB32(dst=srd(tc,3), src="Srd127_96"))
                if tc == "A" and trim and not kernargEarly:
                    module.add(SNop(waitState=4, comment="early A SRD -> VMEM"))
                    for tile in range(3):
                        weightLoad(tile)
                    module.add(laneSetup)

        if not epilogueTrim:
            for tile in dtiles:
                for reg in tile.regList.indices:
                    module.add((VMovB32 if tile.regList.is_vgpr else VAccvgprWrite)(
                        dst=(vgpr if tile.regList.is_vgpr else accvgpr)(reg), src=0))
        if not kernargEarly:
            module.add(SMovB32(dst=srd("A",2), src=hex(0x10000000)))
        if not (entry and trim):
            setupWeights()

        if allCu and entry:
            # One physical wave cooperatively loads both former wave roles.
            # Rotating K-group bits by two is XOR 32 in the byte address.
            module.add(VXorB32(dst=vgpr(bRole1),src0=32,src1=vgpr(bgr)))
        if compact:
            # One 40-byte compact SA panel per 32 descriptor feature rows;
            # DMA replicates it in each wave's unused A-LDS region.
            module.add(SMovB32(dst=srd("MXSA",2),src=40))
            module.add(VAndB32(dst=vgpr(cRegs),src0=63,src1=vgpr("Serial")))
            module.add(VLShiftLeftB32(dst=vgpr(cRegs),shiftHex=2,src=vgpr(cRegs)))
            module.add(VAndB32(dst=vgpr(cRegs+1),src0=63,src1=vgpr("Serial")))
            module.add(VLShiftRightB32(dst=vgpr(cRegs+1),shiftHex=4,src=vgpr(cRegs+1)))
            module.add(VLShiftRightB32(dst=vgpr(tmp),shiftHex=6,src=vgpr("Serial")))
            module.add(VLShiftLeftB32(dst=vgpr(tmp),shiftHex=8,src=vgpr(tmp)))
            module.add(VAddU32(dst=vgpr(cRegs+1),src0=vgpr(cRegs+1),src1=vgpr(tmp)))
            module.add(SMovB32(dst=sgpr(stage),src=4096))
            module.add(VAddU32(dst=vgpr(cRegs+1),src0=sgpr(stage),src1=vgpr(cRegs+1)))
            module.add(SNop(waitState=1))
            module.add(VReadfirstlaneB32(dst=sgpr(stage),src=vgpr(tmp)))
            module.add(SAddU32(dst=mgpr(0),src0=sgpr(stage),src1=4096))
            module.add(SNop(waitState=0))
            module.add(BufferLoadB32(dst=None,vaddr=vgpr(cRegs),saddr=srd("MXSA",size=4),soffset=0,mubuf=MUBUFModifiers(offen=True,lds=True)))

        sbPanel = writer.vgprPool.checkOut(2,tag="mxfp8SBPanel") if scalePreload else None
        if scalePreload:
            module.add(SMovB32(dst=srd("MXSB",2),src=1280))
            module.add(VAndB32(dst=vgpr(sbPanel),src0=63,src1=vgpr("Serial")))
            module.add(VLShiftLeftB32(dst=vgpr(sbPanel),shiftHex=4,src=vgpr(sbPanel)))
            module.add(VLShiftRightB32(dst=vgpr(tmp),shiftHex=6,src=vgpr("Serial")))
            module.add(VLShiftLeftB32(dst=vgpr(tmp),shiftHex=11,src=vgpr(tmp)))
            module.add(VAndB32(dst=vgpr(sbPanel+1),src0=63,src1=vgpr("Serial")))
            module.add(VLShiftLeftB32(dst=vgpr(sbPanel+1),shiftHex=2,src=vgpr(sbPanel+1)))
            module.add(VAddU32(dst=vgpr(sbPanel+1),src0=vgpr(sbPanel+1),src1=vgpr(tmp)))
            module.add(SNop(waitState=1))
            module.add(VReadfirstlaneB32(dst=sgpr(stage),src=vgpr(tmp)))
            module.add(SMovB32(dst=mgpr(0),src=sgpr(stage)))
            module.add(SNop(waitState=0))
            for offset in [0,1024]:
                module.add(BufferLoadB128(dst=None,vaddr=vgpr(sbPanel),saddr=srd("MXSB",size=4),soffset=0,mubuf=MUBUFModifiers(offen=True,lds=True,offset12=offset)))

        def activationLoad(tile):
            module.addComment0("activation and scales tile %u, independent LDS stage" % tile)
            module.add(SMovB32(dst=sgpr(stage), src=stageBytes*tile))
            module.add(SAddU32(dst=sgpr(base), src0=sgpr("LocalWriteBaseAddrB"), src1=sgpr(stage)))
            voff = bgr if entry else tiB.sharedVgprGROffset[0]
            soff = 20480 if entry else tiB.localSubtilesRegister[1].ref(0)
            if entry:
                module.add(SMovB32(dst=sgpr(stage), src=20480))
                soff = sgpr(stage)
            if allCu and entry:
                for role in range(2):
                    for offset, imm, row in [(0,0,0),(3968,128,0),(2048,0,16),(6016,128,16)]:
                        module.add(SMovB32(dst=sgpr(stage),src=(row+8*role)*1280))
                        module.add(SAddU32(dst=mgpr(0),src0=sgpr(base),src1=offset+1024*role))
                        module.add(SNop(waitState=0))
                        module.add(BufferLoadB128(dst=None,vaddr=vgpr(bRole1 if role else bgr),saddr=srd("B",size=4),soffset=sgpr(stage),mubuf=MUBUFModifiers(offen=True,offset12=imm,lds=True)))
            else:
                for offset, imm, so in [(0,0,0),(3968,128,0),(2048,0,soff),(6016,128,soff)]:
                    module.add(SAddU32(dst=mgpr(0), src0=sgpr(base), src1=offset))
                    module.add(SNop(waitState=0, comment="M0 -> LDS DMA spacing"))
                    module.add(BufferLoadB128(dst=None, vaddr=vgpr(voff), saddr=srd("B",size=4), soffset=so,
                        mubuf=MUBUFModifiers(offen=True, offset12=imm, lds=True)))
            if entry:
                module.add(SMovB32(dst=sgpr(stage), src=stageBytes*tile))
            for tc, ti in ([] if scalePreload else ([("MXSB",tiSB)] if compact else [("MXSA",tiSA),("MXSB",tiSB)])):
                module.add(SAddU32(dst=mgpr(0), src0=sgpr("LocalWriteBaseAddr"+tc), src1=sgpr(stage)))
                module.add(SNop(waitState=0, comment="M0 -> scale LDS DMA spacing"))
                module.add(BufferLoadB128(dst=None,vaddr=vgpr(sgr if entry else ti.sharedVgprGROffset[0]),
                    saddr=srd(tc,size=4),soffset=0,mubuf=MUBUFModifiers(offen=True,lds=True)))
            for tc in (["B"] if scalePreload else (["B","MXSB"] if compact else ["B","MXSA","MXSB"])):
                advance(tc,256)

        def readTile(tile):
            b = alt if lrPrefetch and tile % 2 else operands
            if compact:
                sa, sb = (alt+32,alt+34) if lrPrefetch and tile % 2 else (cRegs+2,scaleB)
            else:
                sa, sb = (alt+32,alt+33) if lrPrefetch and tile % 2 else (scaleA,scaleB)
            module.addComment0("tile %u" % tile)
            module.add(SWaitCnt(vlcnt=([28,28,20,8,0] if allCu else ([20,20,12,4,0] if retune else ([16,12,8,4,0] if activationLookahead else ([24,16,8,4,0] if entryFill else ([20,20,16,4,0] if scalePreload else ([24,23,18,4,0] if compact else [28,26,20,4,0]))))))[tile] if ring else 0))
            module.add(SBarrier())
            if activationLookahead and tile < 2:
                activationLoad(tile+3)
            module.add(SMovB32(dst=sgpr(stage),src=stageBytes*tile))
            original=[blr0,blr1,slrA,slrB] if entry else [*tiB.sharedVgprLROffset,tiSA.sharedVgprLROffset[0],tiSB.sharedVgprLROffset[0]]
            assert len(original)==4
            for dst, src in zip(bases, original):
                module.add(VAddU32(dst=vgpr(dst),src0=sgpr(stage),src1=vgpr(src)))
            for i in range(8):
                module.add(DSLoadB128(dst=vgpr(b+4*i,4),src=vgpr(bases[i%2]),
                    ds=DSModifiers(offset=2048*(i//2))))
            if compact:
                module.add(DSLoadB64(dst=vgpr(sa,2),src=vgpr(cRegs+1),ds=DSModifiers(offset=8*tile)))
            else:
                module.add(DSLoadB32(dst=vgpr(sa),src=vgpr(bases[2]),ds=DSModifiers(offset=0)))
            module.add(DSLoadB32(dst=vgpr(sb),src=vgpr(sbPanel+1 if scalePreload else bases[3]),ds=DSModifiers(offset=256*tile if scalePreload else 0)))
        def mmaTile(tile, outstanding=0):
            b = alt if lrPrefetch and tile % 2 else operands
            if compact:
                sa, sb = (alt+32,alt+34) if lrPrefetch and tile % 2 else (cRegs+2,scaleB)
            else:
                sa, sb = (alt+32,alt+33) if lrPrefetch and tile % 2 else (scaleA,scaleB)
            module.add(SWaitCnt(dscnt=outstanding, kmcnt=0))
            # The branch's odd-M tile scale fetch is an aligned pair read.
            # Each wave's selector rotates its own group's scale bytes.
            for ti, reg in [(tiSA, sa), (tiSB, sb)]:
                selector = (sel if ti is tiSA else None) if entry else getattr(ti, "_scalePermSelVgpr", None)
                if selector is not None and ti.scaleMode == "perm" and not (compact and ti is tiSA):
                    module.add(VPermB32(dst=vgpr(reg), src0=vgpr(reg),
                        src1=vgpr(reg), src2=vgpr(selector)))
            module.add(SNop(waitState=1, comment="scale permutation -> MFMA spacing"))
            for k in range(2):
                for n in range(2):
                    dt=dtiles[n];alias=vgpr if dt.regList.is_vgpr else accvgpr
                    module.add(MXMFMAInstruction(instType=InstType.INST_F8,accType=InstType.INST_F32,
                        variant=[16,16,128,1],acc=alias(dt.regList.indices[0],4),
                        a=vgpr(weights+16*tile+8*k,8),b=vgpr(b+16*k+8*n,8),
                        **({"acc2_imm":0} if epilogueTrim and tile == 0 and k == 0 else {"acc2":alias(dt.regList.indices[0],4)}),mxsa=vgpr(sa+k if compact else sa),mxsb=vgpr(sb),
                        vop3=VOP3PModifiers(op_sel=[0,n],op_sel_hi=[0 if compact else k,k])))
            if (not lrPrefetch or tile == 4) and not (entry and epilogueTrim and tile == 4):
                module.add(SNop(waitState=7))
                module.add(SNop(waitState=7,comment="MFMA source WAR before reuse"))

        def compute(tile):
            readTile(tile)
            mmaTile(tile)

        if ring:
            # Three tiles of weight lookahead, all activation/scale stages
            # filled before the first MFMA. Wait counts reflect load issue
            # order: each activation stage is four B + two scale loads.
            if not (entry and trim):
                for tile in range(2 if retune else 3):
                    weightLoad(tile)
            if entryFill:
                for tile in range(3 if activationLookahead else 5):
                    activationLoad(tile)
                    if retune:
                        if tile == 1:
                            weightLoad(2)
                            weightLoad(3)
                        if tile == 2:
                            weightLoad(4)
                    elif tile < 2:
                        weightLoad(tile+3)
            else:
                for tile in range(5):
                    activationLoad(tile)
                weightLoad(3)
            if crossPrefetch:
                # Ten LDS operations per tile. One next tile may remain
                # outstanding while the current tile's four MFMAs execute.
                readTile(0)
                for tile in range(5):
                    if tile < 4:
                        readTile(tile+1)
                    mmaTile(tile,outstanding=10 if tile < 4 else 0)
            else:
                for tile in range(5):
                    compute(tile)
                    if tile == 0 and not entryFill:
                        weightLoad(4)
        else:
            for tile in range(4):
                weightLoad(tile)
            for tile in range(5):
                activationLoad(tile)
                compute(tile)
                if tile == 0:
                    weightLoad(4)
        if earlyA is not None:
            # The final weight read has drained; the lean store may reuse
            # this SRD lease, avoiding the PLSIN0 102-SGPR limit.
            writer.sgprPool.checkIn(earlyA)
            earlyA = None
        if kernel.get("Mxfp8GenLeanEpilogue", False):
            # The fixed five-tile arm stores before the generic tail/store
            # setup, with its own pooled pointer/SRD leases. Runtime guards
            # preserve the shared post-loop fallback for other epilogues.
            module.add(writer.emitMxfp8UnitEpilogue(kernel) if entry and epilogueTrim else writer.emitMxfp8LeanEpilogue(kernel, early=True))
        if writer.states.postLoopStoreInNll:
            module.add(SMovB32(dst=sgpr("PostLoopFusedStore"),src=0,
                comment="shared post-loop epilogue owns the store"))
        module.add(SBranch(labelName=end.getLabelName()))
    if bRole1 is not None:
        writer.vgprPool.checkIn(bRole1)
    if sbPanel is not None:
        writer.vgprPool.checkIn(sbPanel)
    if cRegs is not None:
        writer.vgprPool.checkIn(cRegs)
    if alt is not None:
        writer.vgprPool.checkIn(alt)
    for reg in ([weights,scratch] if lrPrefetch else [weights,operands,scratch]):
        writer.vgprPool.checkIn(reg)
    module.add(fallback)
    if allCu:
        module.add(SEndpgm(comment="one-wave direct launch contract rejected"))
    if earlyA is not None:
        writer.sgprPool.checkIn(earlyA)
    if rawFallback is not None:
        module.add(SWaitCnt(vlcnt=0,comment="drain early ring loads before fallback reuses operand leases"))
        # Direct entry already converted the argument pointer. Its deferred
        # guard failure rejoins after the ordinary preload conversion.
        module.add(SBranch(labelName=entry["ready"].getLabelName()))
        module.add(rawFallback)
        if allCu:
            module.add(SEndpgm(comment="one-wave preloaded contract rejected"))
    return module
