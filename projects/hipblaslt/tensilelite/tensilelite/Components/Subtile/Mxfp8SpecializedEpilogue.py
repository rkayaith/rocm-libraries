# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Specialize native generated store setup; retain every native store instruction."""
from rocisa.code import Module,Label
from rocisa.container import sgpr
from rocisa.instruction import SCmpEQU32,SCBranchSCC0,SBranch,SMovB32,SMovB64


def guarded(writer,normal,exact):
    if getattr(writer,"_mxfp8FixedStoreOwner",False):
        return exact
    module=Module('Mxfp8 specialized-epilogue')
    generic=Label(writer.labels.getNameInc('Mxfp8GenericStoreSetup'),'')
    done=Label(writer.labels.getNameInc('Mxfp8StoreSetupDone'),'')
    module.add(SCmpEQU32(src0=sgpr('Mxfp8EarlyA'),src1=1))
    module.add(SCBranchSCC0(labelName=generic.getLabelName()))
    module.add(exact);module.add(SBranch(labelName=done.getLabelName()))
    module.add(generic);module.add(normal);module.add(done)
    return module


def regularSrd(writer,kernel,normal,ch):
    if ch not in ('C','D'):return normal
    exact=Module('Mxfp8 regular generated SRD')
    exact.add(SMovB64(dst=sgpr('Srd'+ch,2),src=sgpr('Address'+ch,2)))
    exact.add(SMovB32(dst=sgpr('Srd'+ch+'+2'),src='BufferOOB'))
    exact.add(SMovB32(dst=sgpr('Srd'+ch+'+3'),src='Srd127_96'))
    exact.add(writer.shiftSrd(ch))
    return guarded(writer,normal,exact)


def zeroBatch(writer,kernel,normal,channels):
    if any(ch not in ('C','D') for ch in channels):return normal
    # WG1=WG2=0 and a whole-K static owner: regular SRDs already point at
    # the matrix base; native per-lane/orphan vaddr still supplies WG0.
    return guarded(writer,normal,Module('Mxfp8 zero batch store origin'))


def unusedFusedArgs(writer,normal):
    # This is called only inside the native fused arm: its existing predicate
    # also proves alpha1/beta0/null optional pointers. Allocations stay native.
    return guarded(writer,normal,Module('Mxfp8 unused native fused epilogue loads'))
