# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native emission hooks selected by the Solution's MxOpts list."""
from importlib import import_module

def enabled(kernel, shortname):
    return any(x.split('.', 1)[0] == shortname for x in kernel.get('MxOpts', []))

def variant(kernel, shortname):
    return next((x.partition('.')[2] for x in kernel.get('MxOpts', []) if x.split('.', 1)[0] == shortname), '')

def __getattr__(name):
    if name == 'common':
        return import_module(f'{__name__}.common')
    return import_module(f'{__name__}.{name}')

# "geometry" preserves the early pilot5 row before entry preload was folded.
_VARIANTS = {
    'specialized-prologue': {'', 'geometry'},
    'k-loop-unroll4': {'', 'full'},
    **{name: {''} for name in (
        'lds-ring', 'kernarg-preload-loads', 'AIHPBLAS-5999-compact-scales',
        'scale-preload', 'AIHPBLAS-5998-preshuffle', 'preshuffle-to-registers',
        'activation-lookahead', 'mfma-lds-interleave', 'cross-tile-lds-prefetch',
        'aligned-scale-reads', 'specialized-epilogue', 'entry-fill',
        'prefetch-lookahead', 'epilogue-trim', 'wide-output-store')},
}

def validate(opts):
    if not isinstance(opts, list) or any(not isinstance(x, str) for x in opts):
        return 'MxOpts must be a list of optimization names'
    seen = set()
    for entry in opts:
        name, _, suffix = entry.partition('.')
        if name not in _VARIANTS or suffix not in _VARIANTS[name]:
            return f'Unknown MxOpts optimization or variant: {entry}'
        if name in seen:
            return f'MxOpts repeats optimization: {name}'
        seen.add(name)
    return None
