"""Write a paired.py manifest for m4096n128 (hipBLASLt M=4096 N=128 K=1280; PyTorch Y[128,4096] = X[128,1280] @ W[4096,1280].T).

usage: mk.py OUT [--dev] SPEC...
SPEC: label=layout:code[:flags]  (layout plain|p|c|pc; code relative to /workspace/k; flags '+'-joined: diag (not
      validated), neg (negative control: must fail the strict check), w1 (1-wave launch: block 64, grid 320, numWG = skGrid = skTiles = 320))
      flydsl  (tuned FlyDSL replayed on the matched preshuffled W / compact SW buffers)
      prod    (shipped library capture)
      fly:NAME  another FlyDSL config (kernelName without the flydsl_bmm_mxfp8_mfma_ prefix), real call, same buffers
Kernels replay the 2-wave hipb_mm capture (w2n4: MT32x32x256, grid 160 = tiles, no split).
"""
import json
import sys

out = sys.argv[1]
args = sys.argv[2:]
dev = '--dev' in args
args = [x for x in args if x != '--dev']
C = '/workspace/results/cap'
manifest = dict(m=4096, n=128, k=1280, host='cv350-tnndh2-b04-2.tnn.dcgpu', gpu=7 if dev else 6,
                pci_bus='f9' if dev else 'e8', variants=[])
for spec in args:
    if spec == 'flydsl':
        manifest['variants'].append(dict(label='flydsl', capture=f'{C}/flydsl', backend='flydsl'))
        continue
    if spec.startswith('fly:'):
        manifest.setdefault('fly_names', []).append(spec[4:])
        continue
    if spec == 'prod':
        manifest['variants'].append(dict(label='prod', capture=f'{C}/prod', backend='hipbmm', kind='shipped library'))
        continue
    if spec.startswith('cap:'):  # a generated TensileLite kernel replayed from its own hipb_mm capture (row-major W)
        name = spec[4:]
        manifest['variants'].append(dict(label=name, capture=f'{C}/{name}', backend='hipbmm', kind='generated (TensileLite)'))
        continue
    label, rest = spec.split('=', 1)
    parts = rest.split(':')
    layout, code = parts[0], parts[1]
    flags = parts[2].split('+') if len(parts) > 2 else []
    v = dict(diag='diag' in flags, expect_fail='neg' in flags, label=label, capture=f'{C}/ga2d256n4', code=f'/workspace/k/{code}', layout=layout,
             kind='hand-patched assembly')
    if 'fly' in flags:  # FlyDSL assembly replayed from the tuned FlyDSL capture (same kernarg signature)
        v.update(capture=f'{C}/flydsl', backend='flydsl', kind='FlyDSL assembly (replay)')
    for f in flags:  # gNNN: 2-wave launch with grid NNN (numWG = skGrid = skTiles = NNN)
        if f[0] == 'g' and f[1:].isdigit():
            g = int(f[1:]); v['launch'] = dict(block=[128, 1, 1], grid=[g, 1, 1], args={'numWG': g, 'skGrid': g, 'skTiles': g})
    if 'w4' in flags:  # 4-wave launch (block 256), grid 256
        v['launch'] = dict(block=[256, 1, 1], grid=[256, 1, 1], args={})
    if 'ldw' in flags:  # 4-wave launch (2 compute + 2 activation-loader waves), grid 160
        v['launch'] = dict(block=[256, 1, 1], grid=[160, 1, 1], args={})
    if 'w1' in flags:
        v['launch'] = dict(block=[64, 1, 1], grid=[1, 320, 1] if 'fly' in flags else [320, 1, 1],
                           args={} if 'fly' in flags else {'numWG': 320, 'skGrid': 320, 'skTiles': 320})
    manifest['variants'].append(v)
open(out, 'w').write(json.dumps(manifest, indent=2) + '\n')
