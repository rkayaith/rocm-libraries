# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Shared native hook plumbing and stable emitted-symbol compatibility."""
from . import enabled, variant

def common_has_m25600_n32_output(kernel):
    """Descriptor shape shared by the MT128 ring and early-weight owners."""
    return kernel.get("MxDescriptorM") == 25600 and kernel.get("MxDescriptorN") == 32


def common_symbol_tokens(kernel):
    tokens = [
        ('activation-lookahead', 'MGAL1'),
        ('aligned-scale-reads', 'MGASH1'),
        ('AIHPBLAS-5999-compact-scales', 'MGCS1'),
        ('cross-tile-lds-prefetch', 'MGCTP1'),
        ('entry-fill', 'MGEF1'),
        ('epilogue-trim', 'MGET1'),
        ('k-loop-unroll4', 'MGFU1'),
        ('kernarg-preload-loads', 'MGKPL1'),
        ('lds-ring', 'MGLR1'),
        ('mfma-lds-interleave', 'MGMI1'),
        ('specialized-prologue', 'MGPE1'),
        ('AIHPBLAS-5998-preshuffle', 'MGP1'),
        ('preshuffle-to-registers', 'MGRW1'),
        ('scale-preload', 'MGSP1'),
        ('specialized-epilogue', 'MGSE1'),
        ('specialized-prologue', 'MGSG1'),
        ('prefetch-lookahead', 'MGWW1'),
    ]
    return [token for opt, token in tokens if enabled(kernel, opt) and not (token == 'MGPE1' and variant(kernel, opt) == 'geometry')]
