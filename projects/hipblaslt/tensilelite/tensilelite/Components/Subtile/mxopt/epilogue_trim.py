# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native epilogue-trim emission hooks."""
from tensilelite.Components.Subtile import mxopt

def epilogue_trim_emitscaletobpe_379(module):
    return module

def epilogue_trim_assignderivedparameters_2839(printRejectionReason, state):
    from tensilelite.SolutionStructs.Solution import reject
    reject(state,printRejectionReason,"epilogue-trim requires prefetch-lookahead")
    return True

def epilogue_trim_emit_638():
    needsCrossWaveBarrier = False
    return needsCrossWaveBarrier

def epilogue_trim_prolog_1623(dstIdx, readInst, self):
    from tensilelite.Components.GlobalWriteBatch import VMovB32
    assert isinstance(readInst,VMovB32)
    if not hasattr(self,"_mxfp8RawAccumulatorSources"):
      self._mxfp8RawAccumulatorSources={}
    self._mxfp8RawAccumulatorSources[dstIdx]=readInst.srcs[0]

def epilogue_trim_popsubtileaccvgprreads_4196(dstIdx, readInst, self):
    from tensilelite.Components.GlobalWriteBatch import VMovB32
    assert isinstance(readInst, VMovB32)
    if not hasattr(self, "_mxfp8RawAccumulatorSources"):
      self._mxfp8RawAccumulatorSources = {}
    self._mxfp8RawAccumulatorSources[dstIdx] = readInst.srcs[0]

def epilogue_trim_populate_1041(em):
    em.instructions=[]

def epilogue_trim_build_initc_5015(emitter, normal):
    from tensilelite.Components.Subtile.LogicalScheduler import Module
    from tensilelite.Components.Subtile.mxopt.common import common_guarded_store
    return common_guarded_store(emitter.writer,normal,Module("Mxfp8 first fixed MFMA initializes C"))

def epilogue_trim_emitngllmaybefused_5776():
    coordInsts = []
    return coordInsts


from .common import common_guarded_store

def epilogue_trim_initializes_c(emitter, sub_iter_k):
    return getattr(emitter, "_mxfp8FixedTile", None) == 0 and sub_iter_k == 0
