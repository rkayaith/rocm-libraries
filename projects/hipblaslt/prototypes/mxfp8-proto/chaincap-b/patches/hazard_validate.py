# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Strict/20-run, direct bitwise comparison and negative controls for each fixed row/binding."""
import json
from pathlib import Path
from controls import W, jobs, run

audit = []
def extra(spec, option):
    return spec + (',' if len(spec.split(':')) > 4 else ':') + option

for j in jobs:
    vs = [v for v in j['variants'] if v.get('hazard_fixed')]
    if not vs:
        continue
    for binding in j['bindings']:
        positive, negative = [], []
        for v in vs:
            u, f = 'u_' + v['label'], 'f_' + v['label']
            positive += [dict(spec=extra(u + '=' + v['unfixed_spec'].split('=', 1)[1], 'save_ref=1')),
                         dict(spec=extra(f + '=' + v['spec'].split('=', 1)[1], 'bitwise_ref=' + u))]
            negative.append(dict(spec=f + '=' + v['spec'].split('=', 1)[1]))
        tag = 'hazval-' + j['id'] + '-' + binding
        pos = run(tag, j, positive, binding=binding, historical_slots=True)
        neg = run(tag + '-negative', j, negative, negative=True, binding=binding, historical_slots=True)
        for v in vs:
            label = 'f_' + v['label']
            c, n = pos['check'][label], neg['check'][label]
            assert c['ok'] and c['deterministic'] and c['repeat'] == 20
            assert c['bitwise_equal_unfixed'] and c['bitwise_unfixed_slots'] == j['slots']
            assert pos['variants'][label]['source_sha256'] == v['fixed_sha256']
            assert pos['variants']['u_' + v['label']]['source_sha256'] == v['source_sha256']
            assert not n['ok']
            audit.append(dict(batch=j['id'], binding=binding, label=v['label'], fixed_sha256=v['fixed_sha256'],
                              original_sha256=v['source_sha256'], strict=True, repeat=20, deterministic=True,
                              bitwise_equal_unfixed=True, slots=j['slots'], negative_rejected=True, pass_=True))
(W / 'results/hazard-validation.json').write_text(json.dumps(audit, indent=2) + '\n')
print('ALL_HAZARD_VALIDATED', len(audit), flush=True)
