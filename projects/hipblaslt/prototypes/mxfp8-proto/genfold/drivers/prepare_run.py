# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prepare generator-only GPU manifests without importing a GPU runtime."""
from pathlib import Path
import hashlib, json
W = Path(__file__).resolve().parents[1]
for n, gpu, bus in [(32, 4, '85'), (128, 5, '95')]:
    chain = json.loads((W / f'specs/n{n}-chain.json').read_text())
    gen = json.loads((W / f'results/n{n}-generation.json').read_text())
    r = dict(id=f'n{n}-full', shape=f'{n}_1280_4096', M=4096, N=n, K=1280,
             slots=80, tuned_label='tuned', final=chain[-1]['label'], gpu=gpu, bus=bus,
             variants=[dict(label='prod', spec='prod=plain:prod:0:0')])
    for q in gen:
        label = q['label'] + ('_off' if q['plsin'] == 0 else '')
        p = W / q['kernel_path']
        assert hashlib.sha256(p.read_bytes()).hexdigest() == q['source_sha256']
        layout = 'pc' if 'Mxfp8GenPreshuffle' in q['flags'] else ('c' if 'Mxfp8GenCompactScales' in q['flags'] else 'plain')
        mt0, mt1 = q['macro_tile0'], q['macro_tile1']
        assert 4096 % mt0 == 0 and n % mt1 == 0
        grid = 4096 // mt0 * (n // mt1)
        spec = f'{label}={layout}:/workspace/{q["kernel_path"]}:{grid}:0x40010001:block={q["threads"]},info0=0,sk=4096/{n}/1280/{mt0}/{mt1}/256/0'
        if 'Mxfp8GenCompactScales' in q['flags']:
            spec += ',arg.strideMXSA0=40'
        r['variants'].append(dict(label=label, spec=spec, sha256=q['source_sha256']))
    (W / f'specs/n{n}-full.json').write_text(json.dumps([r], indent=2)+'\n')
    print('PREPARED', n, len(r['variants']), flush=True)
(W / 'specs/empty.json').write_text('[]\n')
