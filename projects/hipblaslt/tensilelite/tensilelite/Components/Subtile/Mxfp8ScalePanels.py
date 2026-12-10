# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Full exact-K scale panels, with native aligned LR and PLR operand banks."""
from rocisa.code import Module
from rocisa.container import sgpr,vgpr,mgpr,MUBUFModifiers
from rocisa.instruction import (SMovB32, VAndB32, VLShiftLeftB32, VLShiftRightB32,
    VAddU32, BufferLoadB32, BufferLoadB128, SNop)


from .Mxfp8ExactGeometry import exactLdsOffset


def hasAPanel(kernel):
    return kernel.get("Mxfp8GenScalePreload",False) or ((kernel.get("Mxfp8GenDescriptorM",4096)==8192 or kernel.get("Mxfp8GenDescriptorN",32)==128) and kernel.get("Mxfp8GenCompactScales",False))


def emitScalePanels(writer,kernel):
    if kernel.get("Mxfp8GenDescriptorN",32)==128:
        return emitN128Panels(writer,kernel)
    module=Module('Mxfp8 full scale panels')
    v=writer.vgprPool.checkOut(1,tag='mxfp8ScalePanelAddress')
    module.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr('Serial')))
    module.add(VLShiftLeftB32(dst=vgpr(v),shiftHex=2,src=vgpr(v)))
    if (kernel.get('Mxfp8GenDescriptorM',4096)==8192 or kernel.get('Mxfp8GenDescriptorN',32)==128):
        from rocisa.instruction import SSubU32,SLShiftRightB32,SAddU32
        with writer.allocTmpSgpr(1,tag='mxfp8PanelWave') as st:
            module.add(SSubU32(dst=sgpr(st.idx),src0=sgpr('LocalWriteBaseAddrB'),src1=exactLdsOffset(writer,'B')))
            module.add(SLShiftRightB32(dst=sgpr(st.idx),shiftHex=2,src=sgpr(st.idx)))
            module.add(SAddU32(dst=mgpr(0),src0=sgpr(st.idx),src1=exactLdsOffset(writer,'MXSA')))
    else:
        module.add(SMovB32(dst=mgpr(0),src=exactLdsOffset(writer, 'MXSA')))
    module.add(SNop(waitState=0))
    module.add(BufferLoadB32(dst=None,vaddr=vgpr(v),saddr=sgpr(writer.sgprs['SrdMXSA'],4),soffset=0,
        mubuf=MUBUFModifiers(offen=True,lds=True),comment='full 40-byte MXSA panel'))
    if not kernel.get('Mxfp8GenScalePreload',False):
        writer._mxfp8PreloadedRequests.append(('SA',0,0))
        writer.vgprPool.checkIn(v)
        return module
    module.add(VLShiftLeftB32(dst=vgpr(v),shiftHex=2,src=vgpr(v)))
    module.add(SMovB32(dst=sgpr(writer.sgprs['SrdMXSB']+2),src=1280))
    if (kernel.get('Mxfp8GenDescriptorM',4096)==8192 or kernel.get('Mxfp8GenDescriptorN',32)==128):
        from rocisa.instruction import SSubU32,SLShiftLeftB32,SAddU32
        with writer.allocTmpSgpr(1,tag='mxfp8PanelWave') as st:
            module.add(SSubU32(dst=sgpr(st.idx),src0=sgpr('LocalWriteBaseAddrB'),src1=exactLdsOffset(writer,'B')))
            module.add(SLShiftLeftB32(dst=sgpr(st.idx),shiftHex=1,src=sgpr(st.idx)))
            module.add(SAddU32(dst=mgpr(0),src0=sgpr(st.idx),src1=exactLdsOffset(writer,'MXSB')))
    else:
        module.add(SMovB32(dst=mgpr(0),src=exactLdsOffset(writer, 'MXSB')))
    module.add(SNop(waitState=0))
    for off in (0,1024):
        module.add(BufferLoadB128(dst=None,vaddr=vgpr(v),saddr=sgpr(writer.sgprs['SrdMXSB'],4),soffset=0,
            mubuf=MUBUFModifiers(offen=True,lds=True,offset12=off),comment='full MXSB panel'))
    writer._mxfp8PreloadedRequests.extend([('SA',0,0),('SB',0,0),('SB',0,0)])
    writer.vgprPool.checkIn(v)
    return module


def emitPanelReadBases(writer):
    module=Module('Mxfp8 native panel LR bases')
    ti=writer.states.mxsa.tileInfo
    v=ti.sharedVgprLROffset[0]
    module.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr('Serial')))
    module.add(VLShiftRightB32(dst=vgpr(v),shiftHex=4,src=vgpr(v)))
    if (writer.states.kernel.get('Mxfp8GenDescriptorM',4096)==8192 or writer.states.kernel.get('Mxfp8GenDescriptorN',32)==128):
        wave=writer.vgprPool.checkOut(1,tag='mxfp8PanelLRWave')
        module.add(VLShiftRightB32(dst=vgpr(wave),shiftHex=6,src=vgpr('Serial')))
        module.add(VLShiftLeftB32(dst=vgpr(wave),shiftHex=8,src=vgpr(wave)))
        module.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(wave)))
        module.add(VLShiftLeftB32(dst=vgpr(wave),shiftHex=3,src=vgpr(wave)))
        if writer.states.kernel.get('Mxfp8GenScalePreload',False) and writer.states.kernel.get('Mxfp8GenDescriptorN',32)==32:
            sb=writer.states.mxsb.tileInfo.sharedVgprLROffset[0]
            module.add(VAddU32(dst=vgpr(sb),src0=vgpr(sb),src1=vgpr(wave)))
        writer.vgprPool.checkIn(wave)
    module.add(VAddU32(dst=vgpr(v),src0=exactLdsOffset(writer, 'MXSA'),src1=vgpr(v)))
    if writer.states.kernel.get('Mxfp8GenAlignedScaleHoist',False):
        addr=writer._mxfp8ScaleAddress
        module.add(VAndB32(dst=vgpr(addr),src0="0xfffffffc",src1=vgpr(v)))
        module.add(VAndB32(dst=vgpr(addr+1),src0=3,src1=vgpr(v)))
        module.add(VLShiftLeftB32(dst=vgpr(addr+1),shiftHex=3,src=vgpr(addr+1)))
    return module


def emitN128Panels(writer,kernel):
    from rocisa.instruction import VReadfirstlaneB32,SAddU32,SLShiftLeftB32
    m=Module("native N128 scale panels")
    v=writer.vgprPool.checkOut(2,tag="mxfp8N128Panel")
    with writer.allocTmpSgpr(2,tag="mxfp8N128PanelWave") as st:
        m.add(VLShiftRightB32(dst=vgpr(v+1),shiftHex=6,src=vgpr("Serial")))
        m.add(SNop(1))
        m.add(VReadfirstlaneB32(dst=sgpr(st.idx),src=vgpr(v+1)))
        m.add(VAndB32(dst=vgpr(v),src0=63,src1=vgpr("Serial")))
        m.add(VLShiftLeftB32(dst=vgpr(v),shiftHex=2,src=vgpr(v)))
        m.add(SLShiftLeftB32(dst=sgpr(st.idx+1),src=sgpr(st.idx),shiftHex=8))
        m.add(SAddU32(dst=mgpr(0),src0=sgpr(st.idx+1),src1=exactLdsOffset(writer,"MXSA")))
        m.add(SNop(0))
        m.add(BufferLoadB32(dst=None,vaddr=vgpr(v),saddr=sgpr(writer.sgprs["SrdMXSA"],4),soffset=0,mubuf=MUBUFModifiers(offen=True,lds=True)))
        writer._mxfp8PreloadedRequests.append(("SA",0,0))
        if kernel.get("Mxfp8GenScalePreload",False):
            from rocisa.instruction import VMulU32U24
            m.add(VLShiftLeftB32(dst=vgpr(v),shiftHex=2,src=vgpr(v)))
            m.add(VMulU32U24(dst=vgpr(v+1),src0=1280,src1=vgpr(v+1)))
            m.add(VAddU32(dst=vgpr(v),src0=vgpr(v),src1=vgpr(v+1)))
            m.add(SLShiftLeftB32(dst=sgpr(st.idx+1),src=sgpr(st.idx),shiftHex=11))
            m.add(SAddU32(dst=mgpr(0),src0=sgpr(st.idx+1),src1=exactLdsOffset(writer,"MXSB")))
            m.add(SNop(0))
            for off in (0,1024):
                m.add(BufferLoadB128(dst=None,vaddr=vgpr(v),saddr=sgpr(writer.sgprs["SrdMXSB"],4),soffset=0,mubuf=MUBUFModifiers(offen=True,lds=True,offset12=off)))
                writer._mxfp8PreloadedRequests.append(("SB",0,0))
    writer.vgprPool.checkIn(v)
    return m
