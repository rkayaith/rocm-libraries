# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Publish both K halves once when they share a private whole-K stage."""
from tensilelite.Components.Subtile import mxopt


def coalesced_lds_reuse_n512_whole_stage(kernel):
    return mxopt.lds_ring.lds_ring_n512_gate(kernel)


def coalesced_lds_reuse_n512_publish_once(kernel, state, tile):
    """The final PLR iteration reuses the stage already published at tile18."""
    if not coalesced_lds_reuse_n512_whole_stage(kernel):
        return False
    published=state.setdefault('published_stages',set())
    repeated=tile in published
    published.add(tile)
    return repeated
