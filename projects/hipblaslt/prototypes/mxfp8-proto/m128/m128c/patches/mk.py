"""Write a paired.py manifest for M=1152 N=128 K=5120 (PyTorch Y[128,1152] = X[128,5120] @ W[1152,5120].T).

usage: mk.py OUT [--dev] SPEC...
SPEC: label=layout:code[:block[:grid[:numWG[:diag]]]]  (layout plain|p|c|pc; code relative to /workspace/kernels)
      flydsl  (tuned FlyDSL on the matched preshuffled buffers)
      prod    (shipped library capture)
Kernels are 4-way split-K StreamK launches (MT64x64x256, 4 waves), numWG 144 unless given; grid defaults to numWG.
"""
import json
import sys

out = sys.argv[1]
args = sys.argv[2:]
dev = '--dev' in args
args = [x for x in args if x != '--dev']
m, n, k = 1152, 128, 5120
cap, fcap = 'hipbmm-n128', 'flydsl-n128'
manifest = dict(m=m, n=n, k=k, host='cv350-tnndh2-b04-2.tnn.dcgpu', gpu=7 if dev else 5,
                pci_bus='f9' if dev else '98', variants=[])
for spec in args:
    if spec == 'flydsl':
        manifest['variants'].append(dict(label='flydsl', capture=f'/workspace/results/cap/{fcap}', backend='flydsl'))
        continue
    if spec.startswith('fk:'):
        label, kern = spec[3:].split('=', 1)
        manifest['variants'].append(dict(label=label, backend='flyk', kernel='flydsl_bmm_mxfp8_mfma_' + kern))
        continue
    if spec == 'prod':
        manifest['variants'].append(dict(label='prod', capture=f'/workspace/results/cap/{cap}', backend='hipbmm',
                                         kind='shipped library'))
        continue
    label, rest = spec.split('=', 1)
    parts = rest.split(':') + [''] * 6
    layout, code = parts[0], parts[1]
    block = int(parts[2]) if parts[2] else 256
    numwg = int(parts[4]) if parts[4] else 144
    grid = int(parts[3]) if parts[3] else numwg
    diag = parts[5] == 'diag'
    neg = parts[5] == 'neg'
    altneg = parts[5] == 'altneg'
    naninj = parts[5] == 'naninj'
    hwid = parts[5] == 'hwid'
    manifest['variants'].append(dict(diag=diag, neg=neg, altneg=altneg, naninj=naninj, hwid=hwid,
        label=label, capture=f'/workspace/results/cap/{cap}', code=f'/workspace/kernels/{code}', layout=layout,
        kind='hand-patched assembly',
        launch=dict(block=[block, 1, 1], grid=[grid, 1, 1], args={'numWG': numwg, 'kernel info1': 1073872912},
                    streamk=dict(m=m, n=n, k=k, mt0=64, mt1=64, du=256, grid=numwg, uniform=False))))
open(out, 'w').write(json.dumps(manifest, indent=2) + '\n')
