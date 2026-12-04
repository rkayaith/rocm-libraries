# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Match every original source to the coordinator ledger by exact SHA, including aliases."""
import argparse
import hashlib
import json
from pathlib import Path

W = Path(__file__).resolve().parents[1]
local = W.parent / 'r512fix/results/static-required.json'
p = argparse.ArgumentParser()
p.add_argument('--ledger', type=Path, default=local if local.exists() else Path('/prototypes/round7/r512fix/results/static-required.json'))
a = p.parse_args()
data = a.ledger.read_bytes()
ledger = json.loads(data)
by_sha = {}
for s in ledger['scans']:
    if s.get('symbol') is None:
        by_sha.setdefault(s['sha256'], []).append(s)
counts = dict(clean=0, baseline=0, affected=0)
matches = []
for j in json.loads((W / 'specs/manifest.json').read_text()):
    for v in j['variants']:
        if v['source'] == 'prod':
            continue
        entries = by_sha[v['source_sha256']]
        sites = {e['sites'] for e in entries}
        assert sites == {v['static_sites_before']}, (j['id'], v['label'], sites)
        kind = 'baseline' if v.get('as_shipped_baseline') else 'affected' if sites != {0} else 'clean'
        if kind == 'affected':
            assert v['hazard_fixed'] and v['static_sites_after'] == 0
            assert v['actual_sha256'] == v['fixed_sha256']
            assert all(v['label'] not in old['timing'] for old in j['old'])
        elif kind == 'clean':
            assert v['static_sites_after'] == 0 and v['actual_sha256'] == v['source_sha256']
        counts[kind] += 1
        matches.append(dict(batch=j['id'], label=v['label'], original_sha256=v['source_sha256'], kind=kind,
                            sites_before=v['static_sites_before'], sites_after=v['static_sites_after'],
                            ledger_paths=[e['path'] for e in entries]))
record = dict(ledger_sha256=hashlib.sha256(data).hexdigest(), matching='exact original SHA-256, path aliases allowed',
              counts=counts, missing=[], matches=matches)
(W / 'specs/ledger-match.json').write_text(json.dumps(record, indent=2) + '\n')
print('ALL_LEDGER_MATCHED', len(matches), counts)
