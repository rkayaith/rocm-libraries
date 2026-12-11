# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""ring barrier removal for the exact MT64 by 48 owner."""
from tensilelite.Components.Subtile import mxopt

def ring_barrier_removal_n512_reuse_is_private(kernel):
    """The two per-half WAR barriers are redundant in a three-stage ring."""
    return (mxopt.enabled(kernel,'ring-barrier-removal')
        and mxopt.lds_ring.lds_ring_n512_gate(kernel))

