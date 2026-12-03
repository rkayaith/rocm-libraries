"""Write a paired.py manifest for the m32b shapes.

usage: mk.py OUT {1152|1792} [--dev] SPEC...
SPEC: label=layout:code[:block[:grid]]  (layout plain|p|c|pc; code relative to /workspace/kernels)
      flydsl  (tuned FlyDSL on the matched preshuffled buffers)
      prod    (shipped library capture)
Kernels are 4-way split-K StreamK launches (MT32x32x256), grid = tiles * 4 unless given.
"""
import json
import sys

out, m = sys.argv[1], int(sys.argv[2])
args = sys.argv[3:]
dev = '--dev' in args
args = [x for x in args if x != '--dev']
cap = 'hipbmm-n32' if m == 1152 else f'hipbmm-m{m}-n32'
fcap = 'flydsl-n32' if m == 1152 else f'flydsl-m{m}-n32'
tiles = m // 32
manifest = dict(m=m, n=32, k=5120, host='cv350-tnndh2-b04-2.tnn.dcgpu', gpu=7 if dev else 4,
                pci_bus='f9' if dev else '88', variants=[])
for spec in args:
    if spec == 'flydsl':
        manifest['variants'].append(dict(label='flydsl', capture=f'/workspace/results/cap/{fcap}', backend='flydsl'))
        continue
    if spec == 'prod':
        manifest['variants'].append(dict(label='prod', capture=f'/workspace/results/cap/{cap}', backend='hipbmm',
                                         kind='shipped library'))
        continue
    label, rest = spec.split('=', 1)
    parts = rest.split(':')
    layout, code = parts[0], parts[1]
    block = int(parts[2]) if len(parts) > 2 and parts[2] else 64
    grid = int(parts[3]) if len(parts) > 3 and parts[3] else tiles * 4
    diag = len(parts) > 4 and parts[4] == 'diag'
    manifest['variants'].append(dict(diag=diag,
        label=label, capture=f'/workspace/results/cap/{cap}', code=f'/workspace/kernels/{code}', layout=layout,
        kind='hand-patched assembly',
        launch=dict(block=[block, 1, 1], grid=[grid, 1, 1], args={'numWG': grid, 'kernel info1': 1073807361},
                    streamk=dict(m=m, n=32, k=5120, mt0=32, mt1=32, du=256, grid=grid, uniform=False))))
open(out, 'w').write(json.dumps(manifest, indent=2) + '\n')
