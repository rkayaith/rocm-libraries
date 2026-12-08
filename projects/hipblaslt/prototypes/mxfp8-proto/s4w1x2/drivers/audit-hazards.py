# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Scan the exact measured rows; retain immutable generated baseline sites."""
from pathlib import Path
import hashlib, json, sys
W = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(W / 'patches'))
import hazscan
sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
origins = json.loads((W / 'specs/generation-origin.json').read_text())
rows = json.loads((W / 'specs/chain-manifest.json').read_text())
out = []
for row in rows:
    for variant in row['variants']:
        if variant['label'] == 'prod':
            continue
        source = variant['spec'].split(':')[1].removeprefix('/workspace/')
        path = W / source
        assert sha(path) == variant['sha256']
        report = hazscan.scan(path)
        baseline = variant['label'] == 'tuned'
        if baseline:
            origin = next(q for q in origins if q['M'] == row['M'])
            assert sha(path) == origin['sha256']
        else:
            assert report['sites'] == 0, (source, report['counts'])
        assert report['pk_f32_invalid_opsel'] == 0, source
        out.append(dict(M=row['M'], N=row['N'], K=row['K'], label=variant['label'],
                        source=source, source_sha256=sha(path), unchanged_generated=baseline,
                        acceptance='exact unchanged generated source' if baseline else 'zero hazard sites',
                        scan=report))
(W / 'results/exact-row-hazard-audit.json').write_text(json.dumps(out, indent=2) + '\n')
print('EXACT_ROW_HAZARDS_VERIFIED', len(out), flush=True)
