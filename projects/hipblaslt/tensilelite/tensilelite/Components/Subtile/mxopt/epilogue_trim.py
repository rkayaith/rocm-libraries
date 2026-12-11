# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native epilogue-trim emission hooks."""

from rocisa.code import Module
from tensilelite.Components.Subtile import mxopt



from rocisa.instruction import VMovB32
from tensilelite.Components.Subtile.mxopt.common import common_guarded_store
from rocisa.instruction import BufferStoreB64, SMovB32, SMulI32, SNop, VAddU32, VAndB32, VCvtPkF32toBF16, VCvtPkF32toFP16, VLShiftLeftB32, VLShiftRightB32, VMulLOU32
from tensilelite.Components.GlobalWriteBatch import EXEC, MUBUFModifiers, log2, modTileDim, modTileDistance, modTileRequire
from rocisa.container import sgpr, vgpr
from tensilelite.Components.Subtile.SubtileLsu import lsuGroupCount, lsuStoreSliceCols, wavesPerLsuGroup

def epilogue_trim_reject_missing_lookahead(printRejectionReason, state):
    # Import cycle: Solution -> mxopt.common -> Solution.
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"epilogue-trim requires prefetch-lookahead")
    return True


def epilogue_trim_capture_accumulator_source(dstIdx, readInst, self):
    assert isinstance(readInst,VMovB32)
    if not hasattr(self,"_mxfp8RawAccumulatorSources"):
      self._mxfp8RawAccumulatorSources={}
    self._mxfp8RawAccumulatorSources[dstIdx]=readInst.srcs[0]

def epilogue_trim_capture_orphan_accumulator_source(dstIdx, readInst, self):
    assert isinstance(readInst, VMovB32)
    if not hasattr(self, "_mxfp8RawAccumulatorSources"):
      self._mxfp8RawAccumulatorSources = {}
    self._mxfp8RawAccumulatorSources[dstIdx] = readInst.srcs[0]

def epilogue_trim_discard_final_stage_updates(em):
    em.instructions=[]

def epilogue_trim_replace_accumulator_clear(emitter, normal):
    if mxopt.variant(emitter.kernel, 'epilogue-trim') in ('mt128', 'n512'):
        return normal
    return common_guarded_store(emitter.writer,normal,Module("Mxfp8 first fixed MFMA initializes C"))




def epilogue_trim_initializes_c(emitter, sub_iter_k):
    tile = getattr(emitter, "_mxfp8FixedTile", None)
    if (mxopt.variant(emitter.kernel, 'epilogue-trim') == 'mt128'
            and getattr(emitter.writer, '_mxoptMt128NativeOwner', False)):
        tile = getattr(emitter.writer, '_mxoptMt128CurrentTile', None)
    return tile == 0 and sub_iter_k == 0


def epilogue_trim_store_orphan_rows(self, addrCalc, sumIdx0: int, prefixOffset: int, tt0: int = 0, blockIdxM: int = 0, blockIdxN: int = 0, interior: bool = False, forceSlc: bool = False) -> Module:
  """Emit a 16bit store for an orphan subtile element with no partner.

  Used when MIWaveTile[0] is odd and the last sba=0 element has no sba=1
  partner, or when batch boundaries split an (sba=0, sba=1) pair.

  The layout below is specific to the mfma instruction used here: lane l = LG*16 + r
  owns 4 output values at M-rows (LG*4 + 0..3) and a single N-column
  (l % 16 = r = lane_id & 15).  In column-major (row-first in memory) layout
  these 4 values ARE contiguous
  in memory (consecutive M-rows at fixed N-col), so we use 2x buffer_store_dwordx2
  after packing all 4 16bit values into 2 dwords.

  The per-lane vaddr encodes:
    vaddr = (lane_id & 15) * StrideD1J * bpe   [N-col byte offset within wave tile]
          + vLGDelta                            [LG*4 M-rows * bpe = LG*8 bytes]
          + wg0*MT0*bpe                         [workgroup M byte base]
          + waveId0 * waveM_stride * bpe        [M-wave byte offset within WG]
          + waveId1 * waveN_stride * StrideD1J * bpe  [N-wave byte offset]
  and a constant offset12 = globalOffset (encodes d0 M-tile position within wave).

  The SRD base encodes only wg1*MT1*StrideD1J*bpe (N workgroup offset).
  The M workgroup offset (wg0*MT0*bpe) and wave-within-WG offsets must be
  included in the vaddr explicitly.

  Args:
    addrCalc:     AddrCalculation for the element.
    sumIdx0:      elementSumIdx for the element.
    prefixOffset: parentWriter.states.c.startVgprValu (offset into ValuC).
    forceSlc:     force the slc bit regardless of NonTemporalD.
  """
  module = Module("16bitSubtileScalarStore")
  self.parentWriter.states.subtileCachelineAlignVoffHoisted = None   # reuses the address scratch
  isFp16 = self.kernel["ProblemType"]["DestDataType"].isHalf()
  # An orphan/scalar store changes the addressing context; drop any
  # hoisted paired-store base so the next paired store recomputes vAddrScratch.
  self.parentWriter.states.subtileHoistedAddrArm = -1
  self.parentWriter.states.subtileHoistedAddrDVgpr = -1
  self.parentWriter.states.subtileHoistedAddrBlockN = -1

  ntd = self._epilogueNtd()
  isGlc = bool(ntd & 0x1)
  isSlc = bool((ntd & 0x2) or forceSlc)
  isNT  = bool(ntd & 0x4)

  # align8 exec mask uses scratch, not tmpS01 (primer).
  tmpInrSgpr = self._epilogScratchSgpr(2*self.laneSGPRC)
  # Scratch vgprs from the cvtVgprStruct block (overwritten each call):
  #   vPack+0  : 16bit packed dword (vc=0,1)
  #   vPack+1  : wave ID scratch / 16bit packed dword (vc=2,3)
  #   vPack+2  : per-lane vaddr (N-col byte offset + M offsets)
  #   vPack+3  : temp for N-col byte offset computation
  vPack    = self.cvtVgprStruct.vgprBf16Temp
  vLGDelta = self.cvtVgprStruct.vgprLaneGroupDelta  # LG*4*bpe = LG*8 bytes (pre-computed)

  # addrCalc.globalOffset was computed with bpeCexternal (may be 4 for _GlobalAccumulation kernels),
  # but the 16bit orphan store always targets the final 16bit output (bpeCexternalGSU1=2).
  bpeCurr = self.parentWriter.states.bpeCexternal
  bpe     = self.parentWriter.states.bpeCexternalGSU1  # always 2 for 16bit dest
  globalOffset = addrCalc.globalOffset * bpe // bpeCurr

  def vc(vi):
    idx = sumIdx0 + vi - prefixOffset
    raw = getattr(self, "_mxfp8RawAccumulatorSources", {})
    return raw[idx] if idx in raw else vgpr("ValuC+" + str(idx))

  # Derive the D-stride sgpr name (e.g. "StrideDJ") the same way incrementToNextRow does.
  packedC1  = self.kernel["PackedC1IndicesX"]
  indexChar = self.parentWriter.states.indexChars[packedC1[0]]
  strideD1J = "StrideD%s" % indexChar

  ws     = self.kernel["WavefrontSize"]
  miwg0  = self.kernel["MIWaveGroup"][0]
  miwg1  = self.kernel["MIWaveGroup"][1]
  matM   = self.kernel["MatrixInstM"]
  matN   = self.kernel["MatrixInstN"]

  typeStr = "fp16" if isFp16 else "bf16"
  VCvtPkF32to16 = VCvtPkF32toFP16 if isFp16 else VCvtPkF32toBF16
  module.addComment1(f"{typeStr} orphan subtile tt0={tt0}: pack 4 M-rows (vc=0..3) at fixed N-col, store as 2x dwordx2")

  if (mxopt.enabled(self.kernel, 'wide-output-store')
      and mxopt.wide_output_store.wide_output_store_can_store_orphan_rows(self)
  ):
      return mxopt.wide_output_store.wide_output_store_store_adjacent_token_rows(
          blockIdxN,
          globalOffset,
          isGlc,
          isNT,
          isSlc,
          module,
          self,
          tmpInrSgpr,
          vc,
      )

  # Build per-lane vaddr:
  #   vaddr = (lane_id & 15) * StrideD1J * bpe   [N-col]
  #         + vLGDelta                            [LG*4 M-rows = LG*8 bytes]
  #         + wg0*MT0*bpe                         [M-WG base]
  #         + waveId0*waveM_stride*bpe            [M-wave offset, if miwg0>1]
  #         + waveId1*waveN_stride*StrideD1J*bpe  [N-wave offset, if miwg1>1]
  #         + lsuGroup*sliceCols*StrideD1J*bpe     [LocalSplitU slice, if split]
  # The SRD already encodes wg1*MT1*StrideD1J*bpe (N-WG offset).
  #
  # This address is built from the lane rather than from the coord1
  # ComputeStoreVgprs produces, so the LocalSplitU terms it carries have to
  # be repeated here: the group index sits above waveId1 and must not leak
  # into it, and under a split store the group also owns only its own slice
  # of its wave's columns.
  lsuGroups = lsuGroupCount(self.kernel) if self.kernel["UseSubtileImpl"] else 1
  lsuSliceCols = lsuStoreSliceCols(self.kernel) if self.kernel["UseSubtileImpl"] else 0
  tmpS = tmpInrSgpr
  mt0bpe = self.kernel["MacroTile0"] * bpe

  module.addComment1("compute per-lane orphan vaddr = N_col_off + LG_M_off + wg0_M_off [+ wave offsets]")

  # N-col byte offset: (lane_id & 15) * StrideD1J * bpe
  reuseAddress = (mxopt.enabled(self.kernel, "epilogue-trim")
                  and self._fusedFullTileNoGuards()
                  and (self.kernel["MIWaveGroup"] == [1, 1] or (mxopt.common.common_uses_two_wave_layout(self.kernel)) and self.kernel["MIWaveGroup"]==[2,1]))
  if not reuseAddress or not getattr(self, "_mxfp8OrphanAddressReady", False):
    module.add(VAndB32(dst=vgpr(vPack+2), src0=15, src1=vgpr("Serial"),
                       comment="col_in_wave = lane_id & 15  (N-column index)"))
    module.add(VMulLOU32(dst=vgpr(vPack+3), src0=vgpr(vPack+2), src1=sgpr(strideD1J),
                         comment="col_in_wave * StrideD1J"))
    if bpe == 2:
      module.add(VLShiftLeftB32(dst=vgpr(vPack+2), shiftHex=1, src=vgpr(vPack+3),
                                comment="N_col_off = col_in_wave * StrideD1J * 2"))
    else:
      module.add(VMulLOU32(dst=vgpr(vPack+2), src0=vgpr(vPack+3), src1=bpe,
                           comment="N_col_off = col_in_wave * StrideD1J * bpe"))

    # Add LG M-row offset: vLGDelta = LG*4*bpe = LG*8 bytes (pre-computed at batch start)
    module.add(VAddU32(dst=vgpr(vPack+2), src0=vgpr(vPack+2), src1=vgpr(vLGDelta),
                       comment="vaddr += LG_M_off (= vLGDelta = LG*4*bpe)"))

    # Add M-WG offset: wg0 * MT0 * bpe
    module.add(SMulI32(dst=sgpr(tmpS), src0=sgpr("WorkGroup0"), src1=mt0bpe,
                       comment="wg0_M_off = WorkGroup0 * MT0 * bpe"))
    module.add(VAddU32(dst=vgpr(vPack+2), src0=vgpr(vPack+2), src1=sgpr(tmpS),
                       comment="vaddr += wg0_M_off"))

    # Add M-wave offset: waveId0 * MIWaveTile[0] * matM * bpe.
    if miwg0 > 1:
      wsLog2 = int(log2(ws))
      waveM_stride_bpe = self.kernel["MIWaveTile"][0] * matM * bpe
      modM = modTileDim(self.parentWriter, 0)
      if modM is not None:
        # "modtile" ownership.  Pair part: wave w starts at tile w*(n-1).  Mod
        # tile (the last slot): tile W*(n-1)+w, i.e. w + (W-1)*(n-1) tiles past
        # what the slot's own offset (n-1 tiles) already adds.
        numWavesM, waveTilesM = modM
        if blockIdxM == waveTilesM - 1:
          modTileRequire(self.parentWriter, tt0 == blockIdxM, "the single-tile store of slot %u is given tile %u" % (blockIdxM, tt0))
          waveM_stride_bpe = matM * bpe
          module.add(SMovB32(dst=sgpr(tmpS), src=modTileDistance(numWavesM, waveTilesM)[0] * matM * bpe,
                             comment="mod tile: (W-1)*(n-1) tiles"))
          module.add(VAddU32(dst=vgpr(vPack+2), src0=vgpr(vPack+2), src1=sgpr(tmpS),
                             comment="vaddr += mod tiles base"))
        else:
          waveM_stride_bpe = (waveTilesM - 1) * matM * bpe
      module.add(VLShiftRightB32(dst=vgpr(vPack+3), shiftHex=wsLog2, src=vgpr("Serial"),
                                 comment=f"waveId = Serial >> {wsLog2}"))
      if miwg0 & (miwg0 - 1) == 0:  # power of 2 — use AND mask
        module.add(VAndB32(dst=vgpr(vPack+3), src0=miwg0 - 1, src1=vgpr(vPack+3),
                           comment=f"waveId0 = waveId & {miwg0-1}"))
      else:
        raise NotImplementedError(f"Non-power-of-2 MIWaveGroup[0]={miwg0} not supported in orphan store")
      module.add(SMovB32(dst=sgpr(tmpS), src=waveM_stride_bpe,
                         comment=f"waveM_stride_bpe={waveM_stride_bpe}"))
      module.add(VMulLOU32(dst=vgpr(vPack+3), src0=vgpr(vPack+3), src1=sgpr(tmpS),
                           comment=f"wave_M_off = waveId0 * {waveM_stride_bpe}"))
      module.add(VAddU32(dst=vgpr(vPack+2), src0=vgpr(vPack+2), src1=vgpr(vPack+3),
                         comment="vaddr += wave_M_off"))

    # Add N-wave offset: waveId1 * MIWaveTile[1] * matN * StrideD1J * bpe.
    if miwg1 > 1:
      wsLog2 = int(log2(ws))
      waveN_stride_bpe = self.kernel["MIWaveTile"][1] * matN * bpe
      if modTileDim(self.parentWriter, 1) is not None:
        # "modtile" ownership: the pair part of wave w starts at tile w*(n-1); the
        # SrdD cursor carries the step onto the mod tile.
        modTileRequire(self.parentWriter, not self._subtileAbsRowAddr,
                       "the SrdD cursor carries the step onto the mod tile, and absolute row addressing does not walk it")
        waveN_stride_bpe = (self.kernel["MIWaveTile"][1] - 1) * matN * bpe
      module.add(VLShiftRightB32(dst=vgpr(vPack+3), shiftHex=wsLog2, src=vgpr("Serial"),
                                 comment=f"waveId = Serial >> {wsLog2}"))
      if miwg0 & (miwg0 - 1) == 0:  # miwg0 is power of 2
        module.add(VLShiftRightB32(dst=vgpr(vPack+3), shiftHex=int(log2(miwg0)),
                                   src=vgpr(vPack+3),
                                   comment=f"waveId1 = waveId / {miwg0}"))
      else:
        raise NotImplementedError(f"Non-power-of-2 MIWaveGroup[0]={miwg0} not supported in orphan store")
      if lsuGroups > 1:
        module.add(VAndB32(dst=vgpr(vPack+3), src0=miwg1 - 1, src1=vgpr(vPack+3),
                           comment=f"waveId1 &= {miwg1-1}, dropping the LocalSplitU group bits"))
      module.add(SMovB32(dst=sgpr(tmpS), src=waveN_stride_bpe,
                         comment=f"waveN_stride_bpe={waveN_stride_bpe}"))
      module.add(VMulLOU32(dst=vgpr(vPack+3), src0=vgpr(vPack+3), src1=sgpr(tmpS),
                           comment=f"waveId1 * {waveN_stride_bpe}"))
      module.add(VMulLOU32(dst=vgpr(vPack+3), src0=vgpr(vPack+3), src1=sgpr(strideD1J),
                           comment=f"wave_N_off = waveId1 * {waveN_stride_bpe} * StrideD1J"))
      module.add(VAddU32(dst=vgpr(vPack+2), src0=vgpr(vPack+2), src1=vgpr(vPack+3),
                         comment="vaddr += wave_N_off"))

    # Add the LocalSplitU slice offset: lsuGroup * sliceCols * StrideD1J * bpe.
    if lsuSliceCols:
      groupShift = int(log2(ws * wavesPerLsuGroup(self.kernel)))
      module.add(VLShiftRightB32(dst=vgpr(vPack+3), shiftHex=groupShift, src=vgpr("Serial"),
                                 comment=f"LSU group id = Serial >> {groupShift}"))
      module.add(SMovB32(dst=sgpr(tmpS), src=lsuSliceCols * bpe,
                         comment=f"sliceCols*bpe={lsuSliceCols * bpe}"))
      module.add(VMulLOU32(dst=vgpr(vPack+3), src0=vgpr(vPack+3), src1=sgpr(tmpS),
                           comment=f"lsuGroup * {lsuSliceCols * bpe}"))
      module.add(VMulLOU32(dst=vgpr(vPack+3), src0=vgpr(vPack+3), src1=sgpr(strideD1J),
                           comment=f"lsu_slice_off = lsuGroup * {lsuSliceCols * bpe} * StrideD1J"))
      module.add(VAddU32(dst=vgpr(vPack+2), src0=vgpr(vPack+2), src1=vgpr(vPack+3),
                         comment="vaddr += lsu_slice_off"))

  if reuseAddress:
    self._mxfp8OrphanAddressReady = True

  # Pack all 4 16bit values (consecutive M-rows at fixed N-col) into 2 dwords.
  # vc=0 → M-row+0 (lo16 of dword0), vc=1 → M-row+1 (hi16 of dword0)
  # vc=2 → M-row+2 (lo16 of dword1), vc=3 → M-row+3 (hi16 of dword1)
  #
  module.add(VCvtPkF32to16(dst=vgpr(vPack+0), src0=vc(0), src1=vc(1), comment=f"M-row+0/+1 -> {typeStr}"))
  module.add(VCvtPkF32to16(dst=vgpr(vPack+1), src0=vc(2), src1=vc(3), comment=f"M-row+2/+3 -> {typeStr}"))
  module.add(SNop(waitState=0, comment=f"delay after pk_{typeStr}"))

  # Skipped for a fully-interior block (mask == -1) and in the full-tile fused store,
  # where the mask is all-ones for every block.
  useAlign8 = (self.parentWriter.states.storeAlign8 and not interior
               and not self._fusedFullTileNoGuards())
  if useAlign8:
    self._emitAlign8ExecMask(module, tmpInrSgpr, tmpInrSgpr+1*self.laneSGPRC, blockIdxM, blockIdxN,
                             mGuardOffset=1, rowScaleShift=2)
    module.add(self.getEdgeMovInstType()(EXEC(), sgpr(tmpInrSgpr, self.laneSGPRC), "apply exec mask"))

  module.addComment1(f"buffer_store_b64: write 4 {typeStr} M-rows at fixed N-col (orphan subtile)")
  _soff, _soffTmp = self._subtileStoreSoffset(module, addrCalc)
  module.add(BufferStoreB64(
    src=vgpr(vPack+0, 2),
    vaddr=vgpr(vPack+2),
    saddr=sgpr("SrdD", 4),
    soffset=_soff,
    mubuf=MUBUFModifiers(offen=True, offset12=globalOffset, glc=isGlc, slc=isSlc, nt=isNT),
    comment=f"orphan tt0={tt0} vc=0..3: 4 consecutive M-rows at fixed N-col"
  ))
  if _soffTmp is not None:
    self._epilogScratchFree(_soffTmp)

  if useAlign8:
    module.add(self.getEdgeMovInstType()(EXEC(), -1, "restore exec"))

  self._epilogScratchFree(tmpInrSgpr)
  return module




def epilogue_trim_can_skip_store_lane_math(self, kernel):
    """Select the emit subtile store lane math path."""
    return mxopt.common.common_has_extended_n32_output(kernel) and kernel['MIWaveTile'][0] == 1 and self._plsinFusedNoGuards()



def epilogue_trim_can_skip_output_scale(tc, kw):
    """Select the emit scale to bpe path."""
    return tc == 'D' and kw._plsinFusedNoGuards()


def epilogue_trim_validate_dependencies(printRejectionReason, state):
    """Select the reject missing lookahead path."""
    return (mxopt.enabled(
        state,
        'epilogue-trim',
    ) and (not mxopt.enabled(
        state,
        'prefetch-lookahead',
    ))) and mxopt.epilogue_trim.epilogue_trim_reject_missing_lookahead(
            printRejectionReason,
            state,
        )


def epilogue_trim_can_skip_cross_wave_barrier(self):
    """Select the emit path."""
    return (mxopt.common.common_uses_two_wave_layout(self.kernel)) and self._fusedFullTileNoGuards() and getattr(self.parentWriter, '_mxfp8FixedStoreOwner', False)


def epilogue_trim_can_capture_orphan_accumulator_source(self):
    """Select the capture orphan accumulator source path."""
    return self.kernel['MIArchVgpr'] and self._fusedFullTileNoGuards() and (not self._weaveReadBeforeEpilogue or getattr(self.parentWriter, '_mxfp8FixedStoreOwner', False))


def epilogue_trim_can_capture_accumulator_source(self):
    """Select the capture accumulator source path."""
    return self.kernel['MIArchVgpr'] and self._fusedFullTileNoGuards() and (not self.applyAlpha) and (self.kernel['MacroTile0'] == 16 or ((mxopt.common.common_uses_two_wave_layout(self.kernel)) and self.kernel['MacroTile0'] == 32))


def epilogue_trim_can_discard_final_stage_updates(self, em):
    """Select the discard final stage updates path."""
    return (mxopt.common.common_uses_two_wave_layout(self.kernel)) and getattr(self, '_mxfp8FixedTile', None) == mxopt.common.common_k_stages(self.kernel)-1 and (em.opType in ('lr_inc', 'gr_inc', 'wait_gr', 'sync'))


def epilogue_trim_build_zero_accumulator_mfma(writer, kernel, vgprTileA, vgprTileB, vgprTileC, vgprTileD, scaleAVgpr=-1, scaleBVgpr=-1, scaleAsel=-1, scaleBsel=-1, comment = "", accZero=False):
  # Import cycle: kernel writer -> mxopt hooks -> kernel writer.
  from tensilelite.Components.Subtile.Kernel import (
    InstType,
    MFMAInstruction,
    MXMFMAInstruction,
    Module,
    VOP3PModifiers,
    _selectF8F6F4InstType,
    accvgpr,
    vgpr,
  )
  module = Module()

  vgprAStart = vgprTileA.regList.indices[0]
  vgprBStart = vgprTileB.regList.indices[0]
  vgprCStart = vgprTileC.regList.indices[0]
  vgprDStart = vgprTileD.regList.indices[0]

  opASize = len(vgprTileA.regList.indices)
  opBSize = len(vgprTileB.regList.indices)
  opCSize = len(vgprTileC.regList.indices)
  opDSize = len(vgprTileD.regList.indices)

  # For subtile kernels with agpr overflow, D/C tiles that spilled to the vgpr
  # pool must use vgpr() in the MFMA operands, not accvgpr().
  dIsVgpr = (vgprTileD.regList.pool == writer.vgprPool)
  cIsVgpr = (vgprTileC.regList.pool == writer.vgprPool)
  dAccAlias = vgpr if (dIsVgpr or kernel["MIArchVgpr"]) else accvgpr
  cAccAlias = vgpr if (cIsVgpr or kernel["MIArchVgpr"]) else accvgpr

  aOperand = vgpr(vgprBStart,opBSize) if kernel["SourceSwap"] else vgpr(vgprAStart,opASize)
  bOperand = vgpr(vgprAStart,opASize) if kernel["SourceSwap"] else vgpr(vgprBStart,opBSize)

  miK = kernel["MatrixInstK"]

  if miK == 128:
    # MX FP4: 16x16x128
    mxInstType = _selectF8F6F4InstType(kernel)
    if scaleAVgpr >= 0 and scaleBVgpr >= 0:
      # Use actual loaded scale VGPRs
      module.add(MXMFMAInstruction(instType=mxInstType, accType=InstType.INST_F32, variant=[16,16,miK,1], \
                                   acc=dAccAlias(vgprDStart,opDSize), \
                                   a=aOperand, \
                                   b=bOperand, \
                                   **({"acc2_imm":0} if accZero else {"acc2":cAccAlias(vgprCStart,opCSize)}),\
                                   mxsa=vgpr(scaleAVgpr), mxsb=vgpr(scaleBVgpr), \
                                   vop3=VOP3PModifiers(op_sel=[scaleAsel%2, scaleBsel%2], op_sel_hi=[(scaleAsel>>1)%2, (scaleBsel>>1)%2]), \
                                   comment=comment))
    else:
      # Fallback: use unit scale VGPR pre-initialized to 0x7f7f7f7f (scale=1.0 E8M0).
      # Initialized once in mainLoop() before emitMainAndExitLoops() — VMovB32 cannot live here
      # because InstructionScheduler drops non-MFMA instructions from the MFMA module.
      unitScaleVgpr = kernel.get("_subtileUnitScaleVgpr", -1)
      assert unitScaleVgpr >= 0, \
          "emitMfmaInstruction: plain FP8 fallback requires _subtileUnitScaleVgpr in kernel dict"
      module.add(MXMFMAInstruction(instType=mxInstType, accType=InstType.INST_F32, variant=[16,16,miK,1], \
                                   acc=dAccAlias(vgprDStart,opDSize), \
                                   a=aOperand, \
                                   b=bOperand, \
                                   **({"acc2_imm":0} if accZero else {"acc2":cAccAlias(vgprCStart,opCSize)}),\
                                   mxsa=vgpr(unitScaleVgpr), mxsb=vgpr(unitScaleVgpr), \
                                   comment=comment))
  else:
    # BF16: 16x16x32
    module.add(MFMAInstruction(instType=InstType.INST_BF16, accType=InstType.INST_F32, variant=[16,16,miK,1], mfma1k=False, \
                               acc=dAccAlias(vgprDStart,opDSize), \
                               a=aOperand, \
                               b=bOperand, \
                               **({"acc2_imm":0} if accZero else {"acc2":cAccAlias(vgprCStart,opCSize)}),\
                               comment=comment))

  return module



def epilogue_trim_mt128_skip_input_drain(writer,kernel):
    # The exact owner emitted vlcnt(0), its cross-wave input rendezvous,
    # all terminal operand reads, and dscnt(0) before invoking native NLL.
    # No global stores precede the native fused terminal. The output tile's
    # own DS wait and barrier remain in whole-line-output-store.
    return (mxopt.variant(kernel,'epilogue-trim') == 'mt128'
        and getattr(writer,'_mxoptMt128RetiredTerminal',False))


def epilogue_trim_mt128_accumulator_clear(writer, kernel, normal):
    # Four first-K MFMAs overwrite all sixteen native accumulators using literal zero.
    if mxopt.variant(kernel,'epilogue-trim') == 'mt128' and getattr(writer,'_mxoptMt128NativeOwner',False):
        return Module('epilogue-trim: first native MFMA initializes C')
    return normal



def epilogue_trim_n512_lane_address_is_dead(kernel):
    return (mxopt.variant(kernel, 'epilogue-trim') == 'n512'
        and mxopt.variant(kernel, 'whole-line-output-store') == 'n512')
