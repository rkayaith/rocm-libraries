# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""CPU-only rebuild in a temporary copy, preserving all measured artifacts."""
from pathlib import Path
import json, shutil, subprocess as sp, sys, tempfile, hashlib

W = Path(__file__).resolve().parents[1]
manifest = json.loads((W / 'specs/manifest.json').read_text())
with tempfile.TemporaryDirectory(prefix='mt16chain-rebuild-') as tmp:
    root = Path(tmp)
    for name in ['drivers', 'inputs', 'specs', 'patches']:
        shutil.copytree(W / name, root / name)
    (root / 'results').mkdir()
    for driver in ['prepare.py', 'pad.py', 'lineage.py']:
        sp.run([sys.executable, str(root / 'drivers' / driver)], check=True)
    out = []
    for r in manifest:
        for v in r['variants']:
            if v['label'] == 'prod':
                continue
            path = v['spec'].split(':')[1].removeprefix('/workspace/')
            digest = hashlib.sha256((root / path).read_bytes()).hexdigest()
            assert digest == v['sha256'], (r['shape'], v['label'], digest, v['sha256'])
            out.append(dict(shape=r['shape'], label=v['label'], sha256=digest, exact_match=True))
    (W / 'results/rebuild.json').write_text(json.dumps(out, indent=2) + '\n')
    print('REBUILD_DONE', len(out))
