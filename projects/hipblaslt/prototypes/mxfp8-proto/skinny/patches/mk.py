"""Write a paired.py manifest for the skinny (decode) shapes.

usage: mk.py OUT M N K [--dev] SPEC...
SPEC: flydsl            tuned FlyDSL on the matched preshuffled buffers (capture flydsl-<tag>)
      prod              shipped skinny kernel capture (hipbmm-<tag>)
      label=code[:grid[:block[:diag]]]   patched skinny kernel (.s relative to /workspace/kernels) on the prod capture's
                        kernarg (96-byte custom-kernel layout); grid overrides the launch grid and numWorkGroupsX
<tag> = n<N> for M=1152 K=5120, else m<M>-k<K>-n<N>.
"""
import json
import sys

out, m, n, k = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
args = sys.argv[5:]
dev = '--dev' in args
args = [x for x in args if x != '--dev']
tag = f'n{n}' if (m, k) == (1152, 5120) else f'm{m}-k{k}-n{n}'
manifest = dict(m=m, n=n, k=k, host='cv350-tnndh2-b04-2.tnn.dcgpu', gpu=7 if dev else 4,
                pci_bus='f9' if dev else '88', variants=[])
for spec in args:
    if spec == 'flydsl':
        manifest['variants'].append(dict(label='flydsl', capture=f'/workspace/results/cap/flydsl-{tag}', backend='flydsl'))
        continue
    if spec == 'prod':
        manifest['variants'].append(dict(label='prod', capture=f'/workspace/results/cap/hipbmm-{tag}', backend='hipbmm',
                                         kind='shipped library'))
        continue
    if spec.startswith('fly:'):
        nm = spec[4:]
        short = nm.replace('flydsl_bmm_mxfp8_mfma_', '')
        manifest['variants'].append(dict(label='f_' + short, flyname=nm if nm.startswith('flydsl') else 'flydsl_bmm_mxfp8_mfma_' + nm))
        continue
    label, rest = spec.split('=', 1)
    parts = rest.split(':')
    code = parts[0]
    grid = int(parts[1]) if len(parts) > 1 and parts[1] else None
    block = int(parts[2]) if len(parts) > 2 and parts[2] else None
    diag = len(parts) > 3 and parts[3] == 'diag'
    v = dict(diag=diag, label=label, capture=f'/workspace/results/cap/hipbmm-{tag}', code=f'/workspace/kernels/{code}',
             layout='plain', kind='hand-patched assembly')
    if grid:
        v['grid'] = grid
        v['patch32'] = {92: grid}  # numWorkGroupsX
    import os
    local = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'kernels', code)
    text = open(local).read()
    if '// relayout: v2' in text:
        v['relayout'] = 2
        v['patch32'] = {40: grid}  # numWorkGroupsX moved to the preloaded dwords
    elif 'kernarg_preload_length 11' in text:  # preloaded relayout
        v['relayout'] = 1
    if block:
        v['block'] = block
    manifest['variants'].append(v)
open(out, 'w').write(json.dumps(manifest, indent=2) + '\n')
