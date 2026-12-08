# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Rebuild all measured ports in an isolated CPU-only scratch tree."""
from pathlib import Path
import hashlib, json, shutil, subprocess, sys, tempfile
W = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(W / 'patches'))
import hazscan
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
out = []
with tempfile.TemporaryDirectory(prefix='s4w1x2-reproduce-', dir='/venv') as scratch:
    scratch = Path(scratch)
    shutil.copytree(W / 'drivers', scratch / 'drivers', ignore=shutil.ignore_patterns('__pycache__'))
    shutil.copytree(W / 'kernels/generated', scratch / 'kernels/generated')
    (scratch / 'specs').mkdir()
    for name in ['generate-256.py', 'generate-512.py']:
        subprocess.run([sys.executable, str(scratch / 'drivers' / name)], check=True)
    for row in json.loads((W / 'specs/chain-manifest.json').read_text()):
        for variant in row['variants']:
            if variant['label'] in ['prod', 'tuned', 'old_reference']:
                continue
            source = variant['spec'].split(':')[1].removeprefix('/workspace/')
            raw = scratch / source
            fixed = raw.with_suffix('.fixed.s')
            report = hazscan.fix(raw, fixed)
            assert not report['remaining']
            assert sha(fixed) == variant['sha256'] == sha(W / source), source
            out.append(dict(source=source, source_sha256=sha(fixed), reproduced=True))
(W / 'results/reproduction-audit.json').write_text(json.dumps(out, indent=2) + '\n')
print('PORTS_REPRODUCED', len(out), flush=True)
