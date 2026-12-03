#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify validation/gates and summarize four repeated paired measurements."""
import json
import statistics as st
import sys
from pathlib import Path

r = Path(sys.argv[1]) if len(sys.argv) > 1 else Path('results')
ds = [json.loads((r / f'paired{i}.json').read_text()) for i in range(1, 5)]
ours = ['route-before', 'route-after', 'n512c-before', 'n512c-after']
fly = ['flydsl', 'fly-nb9', 'fly-nb12']
summary = {'shape': {'hipblaslt_M': 1152, 'hipblaslt_N': 512, 'K': 5120}, 'rows': {}, 'deltas': {}, 'gates': {}, 'fly_drift_pct': {}}

def stats(v):
    return {'median_us': st.median(v), 'min_us': min(v), 'max_us': max(v), 'runs_us': v}

positive = json.loads((r / 'check.json').read_text())
negative = json.loads((r / 'negative.json').read_text())
for k in ours + fly:
    c = positive['check'][k]
    assert c['ok'] and c['deterministic'], (k, c)
    if k in ours:
        assert c['bitwise_equal_capture'] and c['repeat'] == 20
    if k != 'flydsl':
        assert not negative['check'][k]['ok'], (k, negative['check'][k])
for i, d in enumerate(ds, 1):
    assert d['flydsl_binding'] == {'same_X_bytes': True, 'same_W_bytes': True}
    for k in ours + fly:
        assert d['check'][k]['ok']
        c = d['slot_check'][k]
        assert c['slots'] == c['distinct_W_ptrs'] == c['distinct_SW_ptrs'] == 72
        if k in ours:
            assert d['check'][k]['deterministic'] and d['check'][k]['bitwise_equal_capture']
    gate = (r / f'idle/paired{i}-gate.txt').read_text().strip()
    assert gate.endswith('PASS'), gate
    summary['gates'][f'paired{i}'] = gate
    if i > 1:
        for k in fly:
            prior = st.median(x['timing'][k]['median_us'] for x in ds[:i - 1])
            drift = 100 * (d['timing'][k]['median_us'] / prior - 1)
            assert abs(drift) < 2, (i, k, drift)
            summary['fly_drift_pct'][f'paired{i}:{k}'] = drift
for k in ours + fly:
    summary['rows'][k] = stats([d['timing'][k]['median_us'] for d in ds])
best = [min(d['timing'][k]['median_us'] for k in fly) for d in ds]
summary['rows']['fly-best-per-run'] = stats(best)
for a, b in [('route-after', 'route-before'), ('n512c-after', 'n512c-before')]:
    summary['deltas'][f'{a}-{b}'] = stats([d['timing'][a]['median_us'] - d['timing'][b]['median_us'] for d in ds])
summary['deltas']['n512c-after-fly-best'] = stats([d['timing']['n512c-after']['median_us'] - f for d, f in zip(ds, best)])
(r / 'paired-summary.json').write_text(json.dumps(summary, indent=2) + '\n')
print(json.dumps(summary, indent=2))
