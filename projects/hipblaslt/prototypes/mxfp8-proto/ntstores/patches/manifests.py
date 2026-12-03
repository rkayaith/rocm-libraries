# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve the committed final launch geometry; GPU6 timing / GPU7 check."""
import json
import socket
from pathlib import Path

root = Path('/workspace')
for name, m, n, block, grid, numwg, mt, info in [
    ('m32-1152', 1152, 32, 64, 200, 200, 32, 1073807361),
    ('m32-1792', 1792, 32, 64, 224, 224, 32, 1073807361),
    ('m128', 1152, 128, 256, 192, 144, 64, 1073872912),
]:
    cap = 'hipbmm-n128' if n == 128 else ('hipbmm-n32' if m == 1152 else 'hipbmm-m1792-n32')
    fcap = cap.replace('hipbmm', 'flydsl')
    variants = []
    for label in ['final', 'd-alt', 'p-alt', 'both']:
        variants.append(dict(label=label, capture=f'/workspace/results/cap/{cap}', code=f'/workspace/kernels/{name}-{label}.s', layout='p', kind='hand-patched assembly', launch=dict(block=[block,1,1], grid=[grid,1,1], args={'numWG':numwg, 'kernel info1':info}, streamk=dict(m=m,n=n,k=5120,mt0=mt,mt1=mt,du=256,grid=numwg,uniform=False))))
    variants.append(dict(label='flydsl',capture=f'/workspace/results/cap/{fcap}',backend='flydsl'))
    for mode, gpu, pci in [('time',6,'e8'), ('check',7,'f9')]:
        manifest = dict(m=m,n=n,k=5120,host=socket.gethostname(),gpu=gpu,pci_bus=pci,variants=variants)
        (root/'results'/f'{name}-{mode}-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
