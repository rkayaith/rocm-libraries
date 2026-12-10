# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Install the native hand scale operand lease in its existing owners."""
from pathlib import Path
R=Path('checkout/projects/hipblaslt/tensilelite/tensilelite/Components/Subtile')
p=R/'mxopt/preshuffle_to_registers.py';s=p.read_text();key='def preshuffle_to_registers_mt128_allocate(writer, state):\n';assert key in s
s=s.replace(key,key+'    preshuffle_to_registers_mt128_scale_bank_lease(writer, state)\n')
s+='''

def preshuffle_to_registers_mt128_scale_bank_lease(writer, state):
    """Match the hand scale operands while this native owner is emitted."""
    kernel = writer.states.kernel
    if not (mxopt.enabled(kernel, 'load-spread') and mxopt.enabled(kernel, 'prologue-trim')):
        return
    base = writer.vgprPool.checkOutAligned(4, 4, tag='mxopt paired scale banks', preventOverflow=False)
    emitter = state['emitter']
    state['scale_bank_lease'] = base
    state['scale_bank_saved'] = emitter.vgprTilesSA, emitter.vgprTilesSB
    a = RegisterTileInfo(writer.vgprPool); a.append(base+3)
    b = RegisterTileInfo(writer.vgprPool); b.append(base)
    emitter.vgprTilesSA, emitter.vgprTilesSB = [a, a], [b, b]


def preshuffle_to_registers_mt128_release_scale_banks(writer, state):
    if 'scale_bank_lease' not in state:
        return
    state['emitter'].vgprTilesSA, state['emitter'].vgprTilesSB = state.pop('scale_bank_saved')
    writer.vgprPool.checkIn(state.pop('scale_bank_lease'))
''';p.write_text(s)
p=R/'mxopt/lds_ring.py';s=p.read_text();key="    lds_ring_module.add(lds_ring_fallback)\n    writer._mxoptMt128NativeOwner = previous_owner"
assert key in s;s=s.replace(key,"    lds_ring_module.add(lds_ring_fallback)\n    if mxopt.enabled(kernel, 'preshuffle-to-registers'):\n        mxopt.preshuffle_to_registers.preshuffle_to_registers_mt128_release_scale_banks(writer, lds_ring_state)\n    writer._mxoptMt128NativeOwner = previous_owner");p.write_text(s)
