# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Split the refill around local reads and the first four MFMAs."""
from rocisa.container import sgpr
from rocisa.instruction import SAddU32, SAddCU32, SNop


def load_spread_mt128_weights(weights):
    # Native GR groups are ordered group, K-half, chunk. Issue K0 for
    # both 16-row groups before LR; K1 follows the first four MFMAs.
    return weights[:2] + weights[4:6], weights[2:4] + weights[6:]


def load_spread_mt128_advance(module, tensor):
    module.add(SAddU32(dst=sgpr('Srd'+tensor),src0=sgpr('Srd'+tensor),src1=4096 if tensor=='A' else 256))
    module.add(SAddCU32(dst=sgpr('Srd'+tensor+'+1'),src0=sgpr('Srd'+tensor+'+1'),src1=0))


def load_spread_mt128_finish(module):
    # Use twelve-cycle refill spacing before the next rendezvous for the exact native owner.
    module.add(SNop(5))
    module.add(SNop(5))
