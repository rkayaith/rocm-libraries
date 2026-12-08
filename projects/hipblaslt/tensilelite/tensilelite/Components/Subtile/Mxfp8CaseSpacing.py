# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Conservative gfx950 issue spacing for the exact case's generic fallback.

The case arms schedule their own waits. Their inherited ordinary prologue,
loops and fallback still need gfx950 VALU/SGPR/EXEC and M0 issue spacing.
This runs on instruction objects at the existing instruction-pass emission
point, before assembly serialization; it does not inspect assembly text.
"""
from rocisa.code import Module
from rocisa.instruction import Instruction, SNop


def spaceCaseFallback(module):
    if module.name.startswith(("Mxfp8", "MXFP8")):
        return
    items = []
    for item in module.items():
        if isinstance(item, Module):
            spaceCaseFallback(item)
        items.append(item)
        if isinstance(item, Instruction):
            if type(item).__name__.startswith("V"):
                # Five cycles cover EXEC -> lane ops (4), VALU SGPR ->
                # VMEM (5), VALU -> MFMA/permlane (2) and VGPR -> lane (1).
                items.append(SNop(waitState=4,comment="gfx950 case fallback VALU issue spacing"))
            else:
                dst = getattr(item,"dst",None)
                if getattr(dst,"regType",None) == "m":
                    items.append(SNop(waitState=0,comment="gfx950 case fallback M0 -> LDS DMA"))
    module.setItems(items)
