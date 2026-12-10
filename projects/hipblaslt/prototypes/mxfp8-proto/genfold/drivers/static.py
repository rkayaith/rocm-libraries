# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""CPU-only full-disassembly hazard scans; compare inherited baselines by exact bytes."""
from pathlib import Path
import hashlib, json, os, sys
W = Path(__file__).resolve().parents[1]
ROCM = Path(os.environ.get('GENFOLD_CPU_ROCM', str(W.parent / 'casefix/environment/rocm-ci'))).resolve()
os.environ['LLVM'] = str(ROCM / 'llvm/bin')
sys.path.insert(0, str(W / 'patches'))
import hazscan
for n in (32, 128):
    rows = json.loads((W / f'results/n{n}-generation.json').read_text())
    out = []
    for q in rows:
        p = W / q['kernel_path']
        assert hashlib.sha256(p.read_bytes()).hexdigest() == q['source_sha256']
        a = hazscan.scan(p)
        assert a['instructions'] > 0
        inherited = q['label'] in ('tuned', 'base', 'miarchvgpr_generated')
        assert not a['pk_f32_invalid_opsel'], (n, q['label'], 'invalid packed FP32')
        if inherited:
            assert q['identical_to_original'], (n, q['label'], 'inherited baseline changed')
        else:
            assert a['sites'] == 0, (n, q['label'], q['plsin'], a['counts'])
        a.update(label=q['label'], plsin=q['plsin'], source_sha256=q['source_sha256'],
                 inherited_byte_identical=inherited, accepted=True)
        out.append(a)
        print('STATIC', n, q['label'], q['plsin'], a['counts'], flush=True)
    (W / f'results/n{n}-static.json').write_text(json.dumps(out, indent=2)+'\n')
print('STATIC_DONE', flush=True)
