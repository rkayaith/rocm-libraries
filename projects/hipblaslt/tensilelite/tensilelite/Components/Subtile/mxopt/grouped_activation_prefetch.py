# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Four-tile refills into the eleven-stage activation ring."""
from tensilelite.Components.Subtile import mxopt


def grouped_activation_prefetch_n512_refills(kernel, tile, distance):
    if not mxopt.enabled(kernel,'grouped-activation-prefetch'):
        return [tile+distance] if tile+distance<20 else []
    return list(range(tile+7,min(tile+11,20))) if tile>=4 and tile%4==0 else []
