# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Closed-form native address emission for the flagged five-tile owner."""
from rocisa.code import Module
from rocisa.container import vgpr, sgpr
from rocisa.instruction import (VAndB32, VBfeU32, VLShiftRightB32,
    VLShiftLeftB32, VLShiftLeftAddU32, VLShiftLeftOrB32, VXorB32,
    VAddU32, VMulU32U24, SMovB32, VMovB32)


def exactLdsOffset(writer, tc):
    return getattr(writer, '_mxfp8ExactLdsOffsets', {}).get(tc, getattr(writer, 'ldsStartOffset'+tc))


def exactStageStride(writer, tc):
    if tc=='B' and writer.states.kernel.get('Mxfp8GenDescriptorN',32)==128 and hasattr(writer,'_mxfp8ExactBStageStride'):
        return writer._mxfp8ExactBStageStride
    if tc in ('A','B') and hasattr(writer,'_mxfp8ExactABStageStride'):
        return writer._mxfp8ExactABStageStride
    return getattr(writer, '_mxfp8ExactBStageStride', writer.ldsTotalSize) if tc == 'B' else writer.ldsTotalSize


def globalAddresses(writer, kernel, bOnly=False):
    m=Module('native exact five-tile GR geometry')
    bOnly = bOnly or kernel.get('Mxfp8GenRegisterWeights', False)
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
        shuffled=kernel.get('Mxfp8GenPreshuffle',False)
        m.add(VLShiftLeftAddU32(dst=vgpr(base),src0=vgpr(wave),shiftHex=4,src1=vgpr(row)))
        m.add(VMulU32U24(dst=vgpr(base),src0=16 if shuffled else 1280,src1=vgpr(base)))
        if shuffled and (kernel.get('Mxfp8GenDescriptorM',4096)==8192 or kernel.get('Mxfp8GenDescriptorN',32)==128):
            m.add(VMulU32U24(dst=vgpr(bit),src0=20224,src1=vgpr(wave)))
            m.add(VAddU32(dst=vgpr(base),src0=vgpr(base),src1=vgpr(bit)))
        m.add(VLShiftLeftAddU32(dst=vgpr(ti.sharedVgprGROffset[0]),src0=vgpr(col),shiftHex=8 if shuffled else 4,src1=vgpr(base)))
        if len(ti.sharedVgprGROffset)>1:
            m.add(VAndB32(dst=vgpr(bit),src0=4,src1=vgpr(col)))
            m.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(col)))
            m.add(VAddU32(dst=vgpr(rot),src0=2,src1=vgpr(rot)))
            m.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(rot)))
            m.add(VAddU32(dst=vgpr(rot),src0=vgpr(rot),src1=vgpr(bit)))
            m.add(VAddU32(dst=vgpr(base),src0=128 if shuffled else 10240,src1=vgpr(base)))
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
    m.add(VMulU32U24(dst=vgpr(base),src0=1280,src1=vgpr(base)))
    m.add(VLShiftLeftAddU32(dst=vgpr(ti.sharedVgprGROffset[0]),src0=vgpr(col),shiftHex=4,src1=vgpr(base)))
    if len(ti.sharedVgprGROffset)>1:
        m.add(VAndB32(dst=vgpr(bit),src0=4,src1=vgpr(col)))
        m.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(col)))
        m.add(VAddU32(dst=vgpr(rot),src0=2,src1=vgpr(rot)))
        m.add(VAndB32(dst=vgpr(rot),src0=3,src1=vgpr(rot)))
        m.add(VAddU32(dst=vgpr(rot),src0=vgpr(rot),src1=vgpr(bit)))
        m.add(VAddU32(dst=vgpr(base),src0=10240,src1=vgpr(base)))
        m.add(VLShiftLeftAddU32(dst=vgpr(ti.sharedVgprGROffset[1]),src0=vgpr(rot),shiftHex=4,src1=vgpr(base)))
    for i,rl in enumerate(ti.localSubtilesRegister):
        assert rl.is_sgpr
        for reg in rl:m.add(SMovB32(dst=sgpr(reg),src=i*20480))
    writer.vgprPool.checkIn(v)
    return m


def localAddresses(writer, kernel):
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
    if not kernel.get('Mxfp8GenRegisterWeights', False):
        m.add(VLShiftRightB32(dst=vgpr(bit),shiftHex=6,src=vgpr('Serial')))
        m.add(VLShiftLeftAddU32(dst=vgpr(bit),src0=vgpr(bit),shiftHex=11,src1=vgpr(base)))
        if exactLdsOffset(writer,'A'):
            m.add(VAddU32(dst=vgpr(bit),src0=exactLdsOffset(writer,'A'),src1=vgpr(bit)))
        for i,reg in enumerate(writer.states.a.tileInfo.sharedVgprLROffset):
            m.add(VLShiftLeftAddU32(dst=vgpr(reg),src0=vgpr(c0 if i==0 else c1),shiftHex=4,src1=vgpr(bit)))
    if exactLdsOffset(writer, 'B'):
        m.add(VAddU32(dst=vgpr(base),src0=exactLdsOffset(writer, 'B'),src1=vgpr(base)))
    for i,reg in enumerate(writer.states.b.tileInfo.sharedVgprLROffset):
        m.add(VLShiftLeftAddU32(dst=vgpr(reg),src0=vgpr(c0 if i==0 else c1),shiftHex=4,src1=vgpr(base)))
    writer.vgprPool.checkIn(v)
    return m


def scaleGlobalAddresses(writer, kernel):
    m=Module('native exact five-tile scale GR geometry')
    if kernel.get('Mxfp8GenRegisterWeights', False):
        return m
    v=writer.vgprPool.checkOut(2,tag='mxfp8ExactScaleGR')
    for ti in (writer.states.mxsa.tileInfo,writer.states.mxsb.tileInfo):
        reg=ti.sharedVgprGROffset[0]
        if ti.tc=='MXSA' and kernel.get('Mxfp8GenCompactScales',False):
            m.add(SMovB32(dst=sgpr('StridesMXSA'),src=40))
            m.add(VAndB32(dst=vgpr(reg),src0=0,src1=vgpr('Serial')))
        else:
            m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=4,src=vgpr('Serial')))
            m.add(VMulU32U24(dst=vgpr(v),src0=1280,src1=vgpr(v)))
            m.add(VAndB32(dst=vgpr(v+1),src0=15,src1=vgpr('Serial')))
            m.add(VLShiftLeftAddU32(dst=vgpr(reg),src0=vgpr(v+1),shiftHex=4,src1=vgpr(v)))
    writer.vgprPool.checkIn(v)
    return m


def localWriteAddresses(writer, kernel):
    m=Module('native exact five-tile LDS write bases')
    if kernel.get('Mxfp8GenRegisterWeights', False) and kernel['NumThreads'] == 64:
        for tc in ('A', 'B', 'MXSA', 'MXSB'):
            m.add(SMovB32(dst=sgpr('LocalWriteBaseAddr'+tc), src=exactLdsOffset(writer, tc)))
        return m
    v=writer.vgprPool.checkOut(1,tag='mxfp8ExactLW')
    from rocisa.instruction import VReadfirstlaneB32, SNop, SLShiftLeftB32, SAddU32
    if kernel.get('Mxfp8GenDescriptorN',32)==128:
        # Keep the wave in its named write-base destination: released argument
        # temporaries may still have pending SMEM writes during entry overlap.
        m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=6,src=vgpr('Serial')))
        m.add(SNop(1,comment='native VALU to readfirstlane spacing'))
        m.add(VReadfirstlaneB32(dst=sgpr('LocalWriteBaseAddrB'),src=vgpr(v)))
        m.add(SLShiftLeftB32(dst=sgpr('LocalWriteBaseAddrA'),src=sgpr('LocalWriteBaseAddrB'),shiftHex=11))
        if exactLdsOffset(writer,'A'):
            m.add(SAddU32(dst=sgpr('LocalWriteBaseAddrA'),src0=exactLdsOffset(writer,'A'),src1=sgpr('LocalWriteBaseAddrA')))
        m.add(SLShiftLeftB32(dst=sgpr('LocalWriteBaseAddrB'),src=sgpr('LocalWriteBaseAddrB'),shiftHex=10))
        for tc in ('MXSA','MXSB','B'):
            m.add(SAddU32(dst=sgpr('LocalWriteBaseAddr'+tc),src0=exactLdsOffset(writer,tc),src1=sgpr('LocalWriteBaseAddrB')))
        writer.vgprPool.checkIn(v)
        return m
    with writer.allocTmpSgpr(1,tag='mxfp8ExactLWWave') as st:
        m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=6,src=vgpr('Serial')))
        m.add(SNop(1,comment='native VALU to readfirstlane spacing'))
        m.add(VReadfirstlaneB32(dst=sgpr(st.idx),src=vgpr(v)))
        m.add(SLShiftLeftB32(dst=sgpr('LocalWriteBaseAddrA'),src=sgpr(st.idx),shiftHex=11))
        if exactLdsOffset(writer,'A'):
            m.add(SAddU32(dst=sgpr('LocalWriteBaseAddrA'),src0=exactLdsOffset(writer,'A'),src1=sgpr('LocalWriteBaseAddrA')))
        m.add(SLShiftLeftB32(dst=sgpr(st.idx),src=sgpr(st.idx),shiftHex=10))
        for tc,start in [('B',exactLdsOffset(writer, 'B')),('MXSA',exactLdsOffset(writer, 'MXSA')),('MXSB',exactLdsOffset(writer, 'MXSB'))]:
            m.add(SAddU32(dst=sgpr('LocalWriteBaseAddr'+tc),src0=start,src1=sgpr(st.idx)))
    writer.vgprPool.checkIn(v)
    return m


def scaleLocalAddresses(writer, kernel):
    m=Module('native exact five-tile scale LR geometry')
    v=writer.vgprPool.checkOut(2,tag='mxfp8ExactScaleLR')
    m.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr('Serial')))
    m.add(VLShiftLeftB32(dst=vgpr(v+1),shiftHex=2,src=vgpr(v)))
    ti=writer.states.mxsb.tileInfo
    m.add(VAddU32(dst=vgpr(ti.sharedVgprLROffset[0]),src0=exactLdsOffset(writer, 'MXSB'),src1=vgpr(v+1)))
    ti=writer.states.mxsa.tileInfo
    if kernel.get('Mxfp8GenCompactScales',False):
        m.add(VLShiftRightB32(dst=vgpr(v),shiftHex=4,src=vgpr(v)))
    else:
        m.add(VMovB32(dst=vgpr(v),src=vgpr(v+1)))
    m.add(VAddU32(dst=vgpr(ti.sharedVgprLROffset[0]),src0=exactLdsOffset(writer, 'MXSA'),src1=vgpr(v)))
    if ti.scalePermSelVgpr is not None and not kernel.get('Mxfp8GenRegisterWeights', False):
        if kernel['MacroTile0']==16 and kernel['NumThreads']==64:
            m.add(VAndB32(dst=vgpr(ti.scalePermSelVgpr),src0=1,src1=sgpr('PersistentIterationEnd')))
        else:
            m.add(VLShiftRightB32(dst=vgpr(ti.scalePermSelVgpr),shiftHex=6,src=vgpr('Serial')))
        from rocisa.instruction import VMulLOU32
        from .SubtileScaleEmit import SCALE_PERM_SEL_DELTA,SCALE_PERM_SEL_IDENTITY
        m.add(VMovB32(dst=vgpr(v+1),src=hex(SCALE_PERM_SEL_DELTA)))
        m.add(VMulLOU32(dst=vgpr(ti.scalePermSelVgpr),src0=vgpr(v+1),src1=vgpr(ti.scalePermSelVgpr)))
        m.add(VAddU32(dst=vgpr(ti.scalePermSelVgpr),src0=hex(SCALE_PERM_SEL_IDENTITY),src1=vgpr(ti.scalePermSelVgpr)))
    writer.vgprPool.checkIn(v)
    return m
