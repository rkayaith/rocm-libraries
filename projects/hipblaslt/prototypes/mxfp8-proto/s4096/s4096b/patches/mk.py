"""Write a paired.py manifest for s4096b (hipBLASLt M=4096 N=32 K=1280; PyTorch Y[32,4096] = X[32,1280] @ W[4096,1280].T).

usage: mk.py OUT [--dev] SPEC...
SPEC: label=layout:code[:flags]  (layout plain|p|c|pc; code relative to /workspace/k; flags '+'-joined: diag (not
      validated), neg (negative control: must fail the strict check), w1 (1-wave launch: block 64, grid 256, numWG = skGrid = skTiles = 256))
      flydsl  (tuned FlyDSL replayed on the matched preshuffled W / compact SW buffers)
      prod    (shipped library capture)
      fly:NAME  another FlyDSL config (kernelName without the flydsl_bmm_mxfp8_mfma_ prefix), real call, same buffers
Kernels replay the round-7 2-wave hipb_mm capture (w2n4: MT32x32x256, grid 128 = tiles, no split).
"""
import json
import sys

out = sys.argv[1]
args = sys.argv[2:]
dev = '--dev' in args
args = [x for x in args if x != '--dev']
C = '/prototypes/round7/s4096/results/cap'
manifest = dict(m=4096, n=32, k=1280, host='cv350-tnndh2-b04-2.tnn.dcgpu', gpu=7 if dev else 6,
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
    label, rest = spec.split('=', 1)
    parts = rest.split(':')
    layout, code = parts[0], parts[1]
    flags = parts[2].split('+') if len(parts) > 2 else []
    v = dict(diag='diag' in flags, expect_fail='neg' in flags, label=label, capture=f'{C}/w2n4', code=f'/workspace/k/{code}', layout=layout,
             kind='hand-patched assembly')
    if 'fly' in flags:  # FlyDSL assembly replayed from the tuned FlyDSL capture (same kernarg signature)
        v.update(capture=f'{C}/flydsl', backend='flydsl', kind='FlyDSL assembly (replay)')
    if 'w1' in flags:
        v['launch'] = dict(block=[64, 1, 1], grid=[1, 256, 1] if 'fly' in flags else [256, 1, 1],
                           args={} if 'fly' in flags else {'numWG': 256, 'skGrid': 256, 'skTiles': 256})
    manifest['variants'].append(v)
open(out, 'w').write(json.dumps(manifest, indent=2) + '\n')
