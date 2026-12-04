# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Expose accepted original -> fixed mappings; validation alone never counts as acceptance."""
import json
from pathlib import Path

W = Path(__file__).resolve().parents[1]
jobs = json.loads((W / 'specs/manifest.json').read_text())
vp = W / 'results/hazard-validation.json'
validation = json.loads(vp.read_text()) if vp.exists() else []
ap = W / 'results/validation-audit.json'
audits = {r['tag']: r for r in json.loads(ap.read_text())['runs']} if ap.exists() else {}
cp = W / 'results/control-audit.json'
controls = {r['tag']: r for r in json.loads(cp.read_text())['controls']} if cp.exists() else {}
accepted, pending = [], []
for j in jobs:
    for v in j['variants']:
        if not v.get('hazard_fixed'):
            continue
        for binding in j['bindings']:
            proof = next((r for r in validation if r['batch'] == j['id'] and r['label'] == v['label'] and r['binding'] == binding and r['fixed_sha256'] == v['actual_sha256']), None)
            orders = []
            for i in (1, 2, 3):
                tag = f'{j["id"]}-{binding}-{i}'
                op, gp = W / 'results' / (tag + '.json'), W / 'results/idle' / (tag + '-gate.json')
                good = False
                if op.exists() and gp.exists():
                    try:
                        d, g = json.loads(op.read_text()), json.loads(gp.read_text())
                        c = d['check'][v['label']]
                        good = bool(g.get('pass_') and g.get('returncode') == 0 and g.get('foreign_vram_max') == 0 and
                                    g.get('foreign_gfx_ns_growth') == 0 and g.get('flydsl_drift', 1) <= .02 and
                                    d['variants'][v['label']].get('source_sha256') == v['actual_sha256'] and
                                    c.get('ok') and c.get('deterministic') and c.get('repeat') == 20 and
                                    audits.get(tag, {}).get('pass_'))
                    except (json.JSONDecodeError, KeyError):
                        pass
                orders.append(dict(order=i, tag=tag, accepted=good, result='results/' + op.name,
                                   gate='results/idle/' + gp.name, independently_audited=bool(audits.get(tag, {}).get('pass_'))))
            control_tag = 'hazval-' + j['id'] + '-' + binding
            validation_good = bool(proof and proof['pass_'] and controls.get(control_tag, {}).get('pass_') and controls.get(control_tag + '-negative', {}).get('pass_'))
            good = bool(validation_good and v['static_sites_after'] == 0 and all(r['accepted'] for r in orders))
            row = dict(batch=j['id'], binding=binding, gpu=j.get('gpu',6), label=v['label'], M=j['M'], N=j['N'], K=j['K'],
                       original_sha256=v['source_sha256'], fixed_sha256=v['actual_sha256'], sites_before=v['static_sites_before'],
                       sites_after=v['static_sites_after'], status='accepted' if good else 'pending',
                       fixed_validation_pass=validation_good, orders=orders,
                       fix_proof='specs/hazard-fixes.json', validation_proof='results/hazard-validation.json')
            (accepted if good else pending).append(row)
record = dict(acceptance_rule='zero-site fix, strict/20det/bitwise/negative validation, and three independently audited timing orders with activity/drift gates',
              accepted_original_to_fixed=accepted, pending=pending,
              accepted_row_bindings=len(accepted), pending_row_bindings=len(pending))
(W / 'results/hazard-acceptance.json').write_text(json.dumps(record, indent=2) + '\n')
print('HAZARD_ACCEPTANCE', len(accepted), 'accepted;', len(pending), 'pending')
