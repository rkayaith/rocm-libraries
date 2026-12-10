# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native emission hooks selected by the Solution's MxOpts list."""
from importlib import import_module

def enabled(kernel, shortname, exclude_variants=()):
    """MT16 variants bypass existing owners because they install independent native hooks."""
    return any(x.split('.', 1)[0] == shortname and x.partition('.')[2] not in exclude_variants
               for x in kernel.get('MxOpts', []))

def variant(kernel, shortname):
    return next((x.partition('.')[2] for x in kernel.get('MxOpts', []) if x.split('.', 1)[0] == shortname), '')

def __getattr__(name):
    if name == 'common':
        return import_module(f'{__name__}.common')
    return import_module(f'{__name__}.{name}')

# "geometry" preserves the early pilot5 row before entry preload was folded.
_VARIANTS = {
    'custom-store-epilogue': {'mt16'},
    'kernarg-preload-loads': {'', 'mt16'},
    'AIHPBLAS-5998-preshuffle': {'', 'mt128', 'mt16'},
    'preshuffle-to-registers': {'', 'mt128', 'mt16'},
    'prefetch-lookahead': {'', 'mt128'},
    'AIHPBLAS-5999-compact-scales': {'', 'mt128'},
    'decoupled-weight-waits': {'mt128'},
    'prologue-trim': {'mt128', 'mt16'},
    'scale-preload': {'', 'mt128'},
    'activation-lookahead': {'', 'mt128'},
    'whole-line-output-store': {'mt128'},
    'copy-issue-order': {'mt128', 'mt16'},
    'load-spread': {'mt128'},
    'epilogue-trim': {'', 'mt128'},
    'lds-ring': {'', 'mt128'},
    'specialized-prologue': {'', 'geometry', 'mt128', 'mt16'},
    'k-loop-unroll4': {'', 'full', 'mt128'},
    **{name: {''} for name in (
        'mfma-lds-interleave', 'cross-tile-lds-prefetch',
        'aligned-scale-reads', 'specialized-epilogue', 'entry-fill',
        'wide-output-store')},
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
