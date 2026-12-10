# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native wide-output-store emission hooks."""

from rocisa.instruction import SLShiftLeftB32, SSubBU32, SSubU32, VBfeU32, VLShiftLeftAddU32
from tensilelite.Components.Subtile import mxopt
from rocisa.code import Module
from rocisa.container import vgpr, sgpr, MUBUFModifiers
from rocisa.instruction import VCvtPkF32toBF16, VPermlane16SwapB32, VAndB32, VLShiftLeftB32, VLShiftRightB32, VAddU32, SMovB64, SNop, BufferStoreB128


def wide_output_store_reject_incompatible_store(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    if not (mxopt.common.common_has_n128_output(state) and mxopt.enabled(state, "epilogue-trim")):
      reject(state,printRejectionReason,"wide-output-store requires exact N128 epilogue trim")
      return True
    return False

def wide_output_store_store_adjacent_token_rows(blockIdxN, globalOffset, isGlc, isNT, isSlc, module, self, tmpInrSgpr, vLGDelta, vPack, vc):
    module.add(mxopt.wide_output_store.wide_output_store_build_wide_orphan_store(
                   self,
                   [vc(i) for i in range(4)],
                   vPack,
                   vLGDelta,
                   globalOffset,
                   blockIdxN,
                   isGlc,
                   isSlc,
                   isNT,
               ))
    self._epilogScratchFree(tmpInrSgpr)
    return module


def wide_output_store_build_wide_orphan_store(self,sources,vPack,vLGDelta,globalOffset,blockN,isGlc,isSlc,isNT):
  """Native adjacent token-subtile packing; retain the fused NLL store owner."""
  m=Module("Mxfp8 native wide orphan store")
  writer=self.parentWriter
  if blockN==0:
    assert not hasattr(writer,"_mxfp8WidePack")
    writer._mxfp8WidePack=writer.vgprPool.checkOutAligned(6,4,tag="mxfp8WideOrphanPack")
  pack=writer._mxfp8WidePack
  off=2 if blockN%2 else 0
  m.add(VCvtPkF32toBF16(dst=vgpr(pack+off),src0=sources[0],src1=sources[1]))
  m.add(VCvtPkF32toBF16(dst=vgpr(pack+off+1),src0=sources[2],src1=sources[3]))
  if blockN%2==0:return m
  m.add(VPermlane16SwapB32(dst=vgpr(pack),src=vgpr(pack+2)))
  m.add(VPermlane16SwapB32(dst=vgpr(pack+1),src=vgpr(pack+3)))
  addr=pack+4;tmp=pack+5
  if blockN==1:
    # Two adjacent token subtiles share one address across both wide stores.
    m.add(VAndB32(dst=vgpr(addr),src0=15,src1=vgpr("Serial")))
    m.add(VLShiftLeftB32(dst=vgpr(addr),shiftHex=13,src=vgpr(addr)))
    m.add(VBfeU32(dst=vgpr(tmp),src0=vgpr("Serial"),src1=4,src2=1))
    m.add(VLShiftLeftAddU32(dst=vgpr(addr),src0=vgpr(tmp),shiftHex=17,src1=vgpr(addr)))
    m.add(VBfeU32(dst=vgpr(tmp),src0=vgpr("Serial"),src1=5,src2=1))
    m.add(VLShiftLeftAddU32(dst=vgpr(addr),src0=vgpr(tmp),shiftHex=4,src1=vgpr(addr)))
    m.add(VLShiftRightB32(dst=vgpr(tmp),shiftHex=6,src=vgpr("Serial")))
    m.add(VLShiftLeftAddU32(dst=vgpr(addr),src0=vgpr(tmp),shiftHex=5,src1=vgpr(addr)))
    with writer.allocTmpSgpr(1,tag="mxfp8WideFeatureWG") as st:
      m.add(SLShiftLeftB32(dst=sgpr(st.idx),src=sgpr("WorkGroup0"),shiftHex=6))
      m.add(VAddU32(dst=vgpr(addr),src0=sgpr(st.idx),src1=vgpr(addr)))
  with writer.allocTmpSgpr(4,alignment=4,tag="mxfp8WideOrphanSrd") as st:
    m.add(SMovB64(dst=sgpr(st.idx,2),src=sgpr("SrdD",2)))
    m.add(SMovB64(dst=sgpr(st.idx+2,2),src=sgpr("SrdD+2",2)))
    m.add(SSubU32(dst=sgpr(st.idx),src0=sgpr(st.idx),src1=131072))
    m.add(SSubBU32(dst=sgpr(st.idx+1),src0=sgpr(st.idx+1),src1=0))
    m.add(SNop(0))
    m.add(BufferStoreB128(src=vgpr(pack,4),vaddr=vgpr(addr),saddr=sgpr(st.idx,4),soffset=0,mubuf=MUBUFModifiers(offen=True,offset12=globalOffset,glc=isGlc,slc=isSlc,nt=isNT)))
  if blockN==3:
    writer.vgprPool.checkIn(pack)
    del writer._mxfp8WidePack
  return m




def wide_output_store_validate_dependencies(printRejectionReason, state):
    """Select the reject incompatible store path."""
    return mxopt.wide_output_store.wide_output_store_reject_incompatible_store(printRejectionReason, state)


def wide_output_store_can_store_orphan_rows(writer):
    return (getattr(writer.parentWriter, "_mxfp8FixedStoreOwner", False)
            and writer._fusedFullTileNoGuards())
