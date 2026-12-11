# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Four token rows by full 256-byte K copies for the token48 native owner."""
from tensilelite.Components.Subtile import mxopt
from rocisa.code import Module
from rocisa.container import sgpr, vgpr, mgpr, DSModifiers, MUBUFModifiers
from rocisa.instruction import (VAndB32, VLShiftRightB32, VLShiftLeftB32,
    VMulLOU32, VLShiftLeftAddU32, VAddU32, VXorB32,
    BufferLoadB128, SNop, DSLoadB128, VReadfirstlaneB32, SLShiftLeftB32, SAddU32)


def wide_row_activation_copies_n512_fixed_reads(kernel):
    return (mxopt.variant(kernel,'wide-row-activation-copies') == 'n512'
        and mxopt.variant(kernel,'AIHPBLAS-5999-compact-scales') == 'n512'
        and mxopt.variant(kernel,'activation-lookahead') == 'n512'
        and mxopt.lds_ring.lds_ring_n512_gate(kernel))


def wide_row_activation_copies_n512_allocate(writer, module, state):
    base = writer.vgprPool.checkOut(9,tag='n512 full-row copy addresses',preventOverflow=False)
    state['wide_lease'] = base
    state['wide_gr'] = [base,base+7,base+8]
    state['wide_wave'] = writer.sgprPool.checkOut(1,tag='n512 copy wave LDS offset',preventOverflow=False)
    module.add(VReadfirstlaneB32(dst=sgpr(state['wide_wave']),src=vgpr('Serial')))
    module.add(SLShiftLeftB32(dst=sgpr(state['wide_wave']),shiftHex=4,src=sgpr(state['wide_wave'])))
    state['wide_lr'] = [[base+1,base+2],[base+3,base+4]]
    p,q = base+5,base+6
    module.add(VAndB32(dst=vgpr(p),src0=15,src1=vgpr('Serial')))
    module.add(VAndB32(dst=vgpr(q),src0=63,src1=vgpr('Serial')))
    module.add(VLShiftRightB32(dst=vgpr(q),shiftHex=4,src=vgpr(q)))
    for half in range(2):
        for chunk in range(2):
            address=state['wide_lr'][half][chunk]
            module.add(VAddU32(dst=vgpr(address),src0=half*8+chunk*4,src1=vgpr(q)))
            module.add(VXorB32(dst=vgpr(address),src0=vgpr(address),src1=vgpr(p)))
            module.add(VLShiftLeftB32(dst=vgpr(address),shiftHex=4,src=vgpr(address)))
            module.add(VLShiftLeftAddU32(dst=vgpr(address),src0=vgpr(p),shiftHex=8,src1=vgpr(address)))
    module.add(VLShiftRightB32(dst=vgpr(base),shiftHex=6,src=vgpr('Serial')))
    module.add(VLShiftLeftAddU32(dst=vgpr(q),src0=vgpr(base),shiftHex=2,src1=vgpr(q)))
    module.add(VXorB32(dst=vgpr(base),src0=vgpr(p),src1=vgpr(q)))
    module.add(VLShiftLeftB32(dst=vgpr(base),shiftHex=4,src=vgpr(base)))
    module.add(VMulLOU32(dst=vgpr(q),src0=sgpr('StrideB1J'),src1=vgpr(q)))
    module.add(VAddU32(dst=vgpr(base),src0=vgpr(q),src1=vgpr(base)))
    module.add(VMulLOU32(dst=vgpr(q),src0=16,src1=sgpr('StrideB1J')))
    for group in (1,2):module.add(VAddU32(dst=vgpr(state['wide_gr'][group]),src0=vgpr(q),src1=vgpr(state['wide_gr'][group-1])))
    if wide_row_activation_copies_n512_fixed_reads(writer.states.kernel):
        # Reuse native LR address slots that the wide/compact owner bypasses.
        registers=state['read_bases']['B']+state['read_bases']['SA']+[state['weight_address'][1]]
        state['wide_fixed_lr']=[registers[:2],registers[2:]]
        native=list(writer.states.a.tileInfo.sharedVgprLROffset)+list(writer.states.b.tileInfo.sharedVgprLROffset)
        assert len(native)==4
        state['wide_last_lr']=[native[:2],native[2:]]
        for frames,origin in ((state['wide_fixed_lr'],61440),(state['wide_last_lr'],122880)):
            for half in range(2):
                for source,destination in zip(state['wide_lr'][half],frames[half]):
                    module.add(VAddU32(dst=vgpr(destination),src0=origin,src1=vgpr(source)))


def wide_row_activation_copies_n512_issue(writer, state, tile):
    groups=[]
    for group in range(3):
        groups.append([SAddU32(dst=mgpr(0),src0=sgpr(state['wide_wave']),src1=tile%state['stage_count']*12288+group*4096),
            SNop(0),BufferLoadB128(dst=None,vaddr=vgpr(state['wide_gr'][group]),saddr=sgpr('SrdB',4),soffset=0,mubuf=MUBUFModifiers(offen=True,lds=True))])
    return groups


def wide_row_activation_copies_n512_reads(scheduler, writer, state, tile, half):
    module=Module('n512 full-row native operand reads')
    reads=[]
    placement=scheduler._partitions[0][half].mfma
    address=state['wide_lease']+5
    stage=tile%state['stage_count']
    for chunk,source in enumerate(state['wide_lr'][half]):
        origin=0
        if 'wide_fixed_lr' in state:
            address=source
            if stage>=5:
                address=state['wide_fixed_lr'][half][chunk]
                origin=61440
            if stage==10:
                address=state['wide_last_lr'][half][chunk]
                origin=122880
        else:
            address=state['wide_lease']+5
            origin=stage*12288
            module.add(VAddU32(dst=vgpr(address),src0=origin,src1=vgpr(source)))
        for group in range(3):
            offset=stage*12288+group*4096-origin
            assert 0<=offset<65536
            index=placement.vgpr_tile_maps['B'][0][group]
            bank=list(scheduler._emitter.vgprTilesB[index])
            read=DSLoadB128(dst=vgpr(bank[chunk*4],4),src=vgpr(address),ds=DSModifiers(offset=offset))
            if 'wide_last_lr' in state:reads.append(read)
            else:module.add(read)
    if reads:
        for group in range(3):
            for chunk in range(2):module.add(reads[chunk*3+group])
    return module
