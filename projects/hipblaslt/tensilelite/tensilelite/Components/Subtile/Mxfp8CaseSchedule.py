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
    BufferLoadB128, DSLoadB128, DSLoadB32, MXMFMAInstruction,
    SAddU32, SAddCU32, SMovB32, SLShiftLeftB32, SCmpEQU32,
    SCBranchSCC0, SBranch, SWaitCnt, SBarrier, SNop,
    VAndB32, VLShiftRightB32, VLShiftLeftB32, VMulLOU32,
    VAddU32, VMovB32, VAccvgprWrite, VPermB32,
)


def emitCaseSchedule(writer, kernel, end):
    module = Module("MXFP8 preshuffle-to-registers five-tile schedule")
    fallback = Label(writer.labels.getNameInc("Mxfp8CaseFallback"), "")
    # This experiment serves one full tile per workgroup. The dispatch
    # predicates also pin dimensions/strides; the normal path retains its
    # original instructions for other StreamK work assignments.
    for field, value in [("LoopCounterL", 5), ("StreamKLocalStart", 0), ("StreamKLocalEnd", 5)]:
        module.add(SCmpEQU32(src0=sgpr(field), src1=value))
        module.add(SCBranchSCC0(labelName=fallback.getLabelName()))
    tiB = writer.states.b.tileInfo
    tiSA, tiSB = writer.states.mxsa.tileInfo, writer.states.mxsb.tileInfo
    dtiles = writer.states.d.tileInfo.vgprTiles
    stageBytes = kernel["_Mxfp8GenStageBytes"]
    ring = kernel.get("Mxfp8GenLdsRing", False)
    # All live operand/register leases come from the writer's pools. No
    # assumption about the baseline allocator's numerical assignment.
    weights = writer.vgprPool.checkOutAligned(80, 4, tag="mxfp8CaseWeights")
    operands = writer.vgprPool.checkOutAligned(32, 4, tag="mxfp8CaseActivations")
    scratch = writer.vgprPool.checkOut(9, tag="mxfp8CaseAddresses")
    aAddr, lane, tmp = scratch, scratch+1, scratch+2
    bases = [scratch+3+i for i in range(4)]
    scaleA, scaleB = scratch+7, scratch+8
    with writer.allocTmpSgpr(2, tag="mxfp8CaseStage") as st:
        stage, base = st.idx, st.idx+1
        for tile in dtiles:
            for reg in tile.regList.indices:
                module.add((VMovB32 if tile.regList.is_vgpr else VAccvgprWrite)(
                    dst=(vgpr if tile.regList.is_vgpr else accvgpr)(reg), src=0))
        module.add(SMovB32(dst=sgpr("SrdA+2"), src=hex(0x10000000)))
        module.add(VLShiftRightB32(dst=vgpr(aAddr), shiftHex=6, src=vgpr("Serial")))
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
            module.add(SAddU32(dst=sgpr("Srd"+tc), src0=sgpr("Srd"+tc), src1=amount))
            module.add(SAddCU32(dst=sgpr("Srd"+tc+"+1"), src0=sgpr("Srd"+tc+"+1"), src1=0))

        def weightLoad(tile):
            module.addComment0("COL16_4R16 weight tile %u" % tile)
            for i in range(4):
                module.add(BufferLoadB128(dst=vgpr(weights+16*tile+4*i, 4),
                    vaddr=vgpr(aAddr), saddr=sgpr("SrdA", 4), soffset=0,
                    mubuf=MUBUFModifiers(offen=True, offset12=1024*i, nt=True)))
            advance("A", 4096)

        def activationLoad(tile):
            module.addComment0("activation and scales tile %u, independent LDS stage" % tile)
            module.add(SMovB32(dst=sgpr(stage), src=stageBytes*tile))
            module.add(SAddU32(dst=sgpr(base), src0=sgpr("LocalWriteBaseAddrB"), src1=sgpr(stage)))
            voff = tiB.sharedVgprGROffset[0]
            soff = tiB.localSubtilesRegister[1].ref(0)
            for offset, imm, so in [(0,0,0),(3968,128,0),(2048,0,soff),(6016,128,soff)]:
                module.add(SAddU32(dst=mgpr(0), src0=sgpr(base), src1=offset))
                module.add(SNop(waitState=0, comment="M0 -> LDS DMA spacing"))
                module.add(BufferLoadB128(dst=None, vaddr=vgpr(voff), saddr=sgpr("SrdB",4), soffset=so,
                    mubuf=MUBUFModifiers(offen=True, offset12=imm, lds=True)))
            for tc, ti in [("MXSA",tiSA),("MXSB",tiSB)]:
                module.add(SAddU32(dst=mgpr(0), src0=sgpr("LocalWriteBaseAddr"+tc), src1=sgpr(stage)))
                module.add(SNop(waitState=0, comment="M0 -> scale LDS DMA spacing"))
                module.add(BufferLoadB128(dst=None,vaddr=vgpr(ti.sharedVgprGROffset[0]),
                    saddr=sgpr("Srd"+tc,4),soffset=0,mubuf=MUBUFModifiers(offen=True,lds=True)))
            for tc in ["B","MXSA","MXSB"]:
                advance(tc,256)

        def compute(tile):
            module.addComment0("tile %u" % tile)
            module.add(SWaitCnt(vlcnt=[28,26,20,4,0][tile] if ring else 0))
            module.add(SBarrier())
            module.add(SMovB32(dst=sgpr(stage),src=stageBytes*tile))
            original=[*tiB.sharedVgprLROffset,tiSA.sharedVgprLROffset[0],tiSB.sharedVgprLROffset[0]]
            assert len(original)==4
            for dst, src in zip(bases, original):
                module.add(VAddU32(dst=vgpr(dst),src0=sgpr(stage),src1=vgpr(src)))
            for i in range(8):
                module.add(DSLoadB128(dst=vgpr(operands+4*i,4),src=vgpr(bases[i%2]),
                    ds=DSModifiers(offset=2048*(i//2))))
            module.add(DSLoadB32(dst=vgpr(scaleA),src=vgpr(bases[2]),ds=DSModifiers(offset=0)))
            module.add(DSLoadB32(dst=vgpr(scaleB),src=vgpr(bases[3]),ds=DSModifiers(offset=0)))
            module.add(SWaitCnt(dscnt=0, kmcnt=0))
            # The branch's odd-M tile scale fetch is an aligned pair read.
            # Each wave's selector rotates its own group's scale bytes.
            for ti, reg in [(tiSA, scaleA), (tiSB, scaleB)]:
                selector = getattr(ti, "_scalePermSelVgpr", None)
                if selector is not None and ti.scaleMode == "perm":
                    module.add(VPermB32(dst=vgpr(reg), src0=vgpr(reg),
                        src1=vgpr(reg), src2=vgpr(selector)))
            module.add(SNop(waitState=1, comment="scale permutation -> MFMA spacing"))
            for k in range(2):
                for n in range(2):
                    dt=dtiles[n];alias=vgpr if dt.regList.is_vgpr else accvgpr
                    module.add(MXMFMAInstruction(instType=InstType.INST_F8,accType=InstType.INST_F32,
                        variant=[16,16,128,1],acc=alias(dt.regList.indices[0],4),
                        a=vgpr(weights+16*tile+8*k,8),b=vgpr(operands+16*k+8*n,8),
                        acc2=alias(dt.regList.indices[0],4),mxsa=vgpr(scaleA),mxsb=vgpr(scaleB),
                        vop3=VOP3PModifiers(op_sel=[0,n],op_sel_hi=[k,k])))
            module.add(SNop(waitState=7))
            module.add(SNop(waitState=7,comment="MFMA source WAR before reuse"))

        if ring:
            # Three tiles of weight lookahead, all activation/scale stages
            # filled before the first MFMA. Wait counts reflect load issue
            # order: each activation stage is four B + two scale loads.
            for tile in range(3):
                weightLoad(tile)
            for tile in range(5):
                activationLoad(tile)
            weightLoad(3)
            for tile in range(5):
                compute(tile)
                if tile == 0:
                    weightLoad(4)
        else:
            for tile in range(4):
                weightLoad(tile)
            for tile in range(5):
                activationLoad(tile)
                compute(tile)
                if tile == 0:
                    weightLoad(4)
        if kernel.get("Mxfp8GenLeanEpilogue", False):
            # The fixed five-tile arm stores before the generic tail/store
            # setup, with its own pooled pointer/SRD leases. Runtime guards
            # preserve the shared post-loop fallback for other epilogues.
            module.add(writer.emitMxfp8LeanEpilogue(kernel, early=True))
        if writer.states.postLoopStoreInNll:
            module.add(SMovB32(dst=sgpr("PostLoopFusedStore"),src=0,
                comment="shared post-loop epilogue owns the store"))
        module.add(SBranch(labelName=end.getLabelName()))
    for reg in [weights,operands,scratch]:
        writer.vgprPool.checkIn(reg)
    module.add(fallback)
    return module
