# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit accepted evidence independently of the runner's saved PASS flag."""
import json
import random
import statistics
from pathlib import Path

W = Path(__file__).resolve().parents[1]
jobs = json.loads((W / 'specs/manifest.json').read_text())
audit, pending = [], []
own_file=W/'results/own-pids.jsonl'
own=[]
for own_file in (W/'results/own-pids.jsonl',W/'results/own-pids-g5.jsonl',W/'results/own-pids-g4.jsonl'):
    if own_file.exists(): own.extend(json.loads(x) for x in own_file.read_text().splitlines())
pilot_path = W / 'results/pilot-determinism.json'
pilot = json.loads(pilot_path.read_text()) if pilot_path.exists() else None
for j in jobs:
    for binding in j['bindings']:
        previous_fly=[]
        for i in (1, 2, 3):
            tag = f'{j["id"]}-{binding}-{i}'
            p, gp = W / 'results' / (tag + '.json'), W / 'results/idle' / (tag + '-gate.json')
            if not p.exists() or not gp.exists():
                pending.append(tag)
                continue
            d, g = json.loads(p.read_text()), json.loads(gp.read_text())
            errors = []
            def need(ok, why):
                if not ok:
                    errors.append(why)
            gpu=j.get('gpu',6)
            bus={4:'88',5:'98',6:'e8'}[gpu]
            need(d.get('physical_gpu',6)==gpu and g.get('gpu',6)==gpu, 'assigned physical GPU')
            need(g.get('pass_'), 'saved activity gate')
            need(g.get('returncode') == 0, 'runner return code')
            need(g.get('foreign_vram_max') == 0 and g.get('foreign_gfx_ns_growth') == 0, 'foreign activity')
            raw_ok=False
            for raw in (W/'results/idle').glob(tag+'-a*.jsonl'):
                samples=[json.loads(x) for x in raw.read_text().splitlines()]
                if len(samples)!=g.get('samples'): continue
                foreign={}
                vmax=0
                for sample in samples:
                    for proc in sample['procs']:
                        if proc['ours']: continue
                        vmax=max(vmax,proc['vram'])
                        foreign.setdefault(proc['pid'],[]).append(proc['gfx_ns'])
                growth=max([max(v)-min(v) for v in foreign.values()] or [0])
                idle=lambda sample: sample['busy']==0 and sample['vram']<400000000 and all(proc['vram']==0 for proc in sample['procs'] if not proc['ours'])
                if vmax==0 and growth==0 and idle(samples[0]) and idle(samples[-1]): raw_ok=True
            need(raw_ok,'independent raw foreign-activity / before-after idle gate')
            need(g.get('flydsl_drift', 1) <= .02, 'FlyDSL drift')
            ft=d['timing']['flydsl']['median_us']
            need(not previous_fly or abs(ft/statistics.median(previous_fly)-1)<=.02, 'independent FlyDSL drift')
            previous_fly.append(ft)
            need(any(r.get('tag')==tag and 'RT_BUS='+bus in r.get('cmd',[]) and ('rkayaith-aiter-custom-hipblaslt-image-proto-r7-chaincap-b'+('-g'+str(gpu) if gpu!=6 else '')) in r.get('cmd',[]) for r in own), 'recorded GPU/container launch')
            need(d.get('flydsl_binding', {}).get('same_X_bytes') and d.get('flydsl_binding', {}).get('same_W_bytes'), 'paired FlyDSL bytes')
            need(d.get('slots') == j['slots'], 'historical slot count')
            need(d.get('window_method') == 'sustained3s' and d.get('window_requested_s') == 3, 'sustained window')
            cap = d.get('telemetry', {}).get('cap_w', {})
            need(cap.get('min') == 1000 and cap.get('max') == 1000, 'unchanged 1000 W cap')
            orders = d.get('pass_orders', [])
            need(len(orders) == 2 and orders[0] == orders[1][::-1], 'forward/reverse passes')
            core = [v['label'] for v in j['variants'] if v['label'] != 'prod' and not v.get('unavailable')] + [f.split('=')[0] for f in j['fly']] + ['flydsl']
            expected = list([core, core[::-1], random.Random(88).sample(core, len(core))][i-1])
            at = [0, len(expected)//2, len(expected)][i-1]
            expected[at:at] = ['sacL', 'prod', 'sacR']
            need(orders[0] == expected, 'exact assigned forward/reverse/shuffled arrangement')
            for f in j['fly']:
                label, name = f.split('=', 1)
                if name.startswith('8w_'):
                    name = 'flydsl_mxfp8_8w_256x256x128_F8_F8_B16_' + name[3:]
                elif not name.startswith('flydsl_'):
                    name = 'flydsl_bmm_mxfp8_mfma_' + name
                need(f in d['argv'] and d['check'].get(label, {}).get('kernel_name') == name, label + ' exact FlyDSL candidate')
            for order in orders:
                at = order.index('prod')
                need(at > 0 and at < len(order)-1 and order[at-1].startswith('sac') and order[at+1].startswith('sac'), 'production flanks')
            for v in j['variants']:
                label = v['label']
                c = d['check'].get(label, {})
                need(c.get('ok') and c.get('deterministic') and c.get('repeat') == 20, label + ' strict / 20-run determinism')
                if v['source']=='prod' and v.get('hsaco_sha256'):
                    need(d['variants'][label].get('hsaco_sha256')==v['hsaco_sha256'], label+' exact shipped code object')
                if v['source'] != 'prod':
                    need(d['variants'][label].get('source_sha256') == v.get('actual_sha256'), label + ' exact selected source')
                    need(v.get('as_shipped_baseline') or v.get('static_sites_after') == 0, label + ' no owned hazard sites')
                    if v.get('hazard_fixed'):
                        fp = W / 'specs/hazard-fixes.json'
                        fixes = json.loads(fp.read_text()) if fp.exists() else []
                        need(any(f['original_sha256'] == v['source_sha256'] and f['fixed_sha256'] == v['actual_sha256'] and f['sites_after'] == 0 for f in fixes), label + ' zero-site rescan proof')
                        hp = W / 'results/hazard-validation.json'
                        hv = json.loads(hp.read_text()) if hp.exists() else []
                        need(any(r['batch'] == j['id'] and r['binding'] == binding and r['label'] == label and r['fixed_sha256'] == v['actual_sha256'] and r['pass_'] for r in hv), label + ' fixed-vs-unfixed validation')
                    else:
                        need(v.get('actual_sha256') == v['source_sha256'], label + ' exact historical source')
                if v.get('expected_bitwise'):
                    need(c.get('bitwise_equal_capture'), label + ' bitwise production equality')
                if v.get('expected_out_sha256'):
                    need(c.get('out_sha256') == v['expected_out_sha256'], label + ' historical probe output bytes')
            for label, c in d['check'].items():
                need(c.get('ok'), label + ' strict check')
                if label in d['variants']:
                    need(c.get('deterministic') and c.get('repeat') == 20, label + ' 20-run determinism')
                else:
                    pc = pilot['check'].get(label, {}) if pilot and j['id'] == 'big8k-chain1' else {}
                    need(c.get('deterministic') or (pc.get('ok') and pc.get('deterministic') and pc.get('repeat')==20 and pc.get('kernel_name')==c.get('kernel_name')), label + ' FlyDSL 20-run determinism')
            for label, s in d.get('slot_check', {}).items():
                need(s['distinct_W_ptrs'] == j['slots'] and s['distinct_SW_ptrs'] == j['slots'], label + ' rotating weights/scales')
                need(s['distinct_X_ptrs'] == (j['slots'] if binding == 'full' else 1), label + ' activation binding')
            source = next(v for v in j['variants'] if v['label'] != 'prod' and not v.get('unavailable'))
            for label in ('sacL', 'sacR'):
                need(d['variants'][label].get('hsaco_sha256') == source['hsaco_sha256'] if source['source']=='prod' else d['variants'][label].get('source_sha256') == source['actual_sha256'], label + ' exact identical-copy source')
            for label, windows in d.get('ptime', {}).items():
                need(len(windows) == 2, label + ' two sustained passes')
                for window in windows:
                    need(window.get('n', 0) >= 35, label + ' retained telemetry window')
                    if 'window_s' in window:
                        need(window['window_s'] >= 3 and window['retained_s'] >= 2, label + ' actual sustained duration')
            audit.append(dict(tag=tag, pass_=not errors, errors=errors))
(W / 'results/validation-audit.json').write_text(json.dumps(dict(runs=audit, pending=pending), indent=2) + '\n')
bad = [r for r in audit if not r['pass_']]
print(f'{len(audit)} accepted files audited; {len(bad)} need attention; {len(pending)} pending')
for row in bad[:12]:
    print(row['tag'], row['errors'])

# Independently inspect raw controls, rather than trusting their summary PASS.
controls, control_pending = [], []
def control(tag, expected, negative=False, slots=None):
    p, gp = W / 'results' / (tag + '.json'), W / 'results/idle' / (tag + '-gate.json')
    if not p.exists() or not gp.exists():
        control_pending.append(tag)
        return
    d, g = json.loads(p.read_text()), json.loads(gp.read_text())
    errors = []
    if not (g.get('pass_') and g.get('returncode') == 0 and g.get('foreign_vram_max') == 0 and g.get('foreign_gfx_ns_growth') == 0):
        errors.append('activity / return code')
    if slots is not None and d.get('slots') != slots:
        errors.append('historical slot count')
    for label, sha in expected.items():
        c = d.get('check', {}).get(label, {})
        if c.get('ok') is not (not negative) or not c.get('deterministic') or c.get('repeat') != 20:
            errors.append(label + ' expected strict result / 20-run determinism')
        if sha and d.get('variants', {}).get(label, {}).get('source_sha256') != sha:
            errors.append(label + ' exact source')
    controls.append(dict(tag=tag, pass_=not errors, errors=errors))

selected = {}
for j in jobs:
    selected.setdefault(j['shape'], (j, next(v for v in j['variants'] if v['label'] != 'prod' and not v.get('unavailable'))))
    fixed = [v for v in j['variants'] if v.get('hazard_fixed')]
    for binding in j['bindings'] if fixed else []:
        tag = 'hazval-' + j['id'] + '-' + binding
        expected = {prefix + v['label']: v['source_sha256'] if prefix == 'u_' else v['fixed_sha256'] for v in fixed for prefix in ('u_', 'f_')}
        control(tag, expected, slots=j['slots'])
        control(tag + '-negative', {'f_' + v['label']: v['fixed_sha256'] for v in fixed}, negative=True, slots=j['slots'])
        p = W / 'results' / (tag + '.json')
        if p.exists():
            d = json.loads(p.read_text())
            row = next(r for r in controls if r['tag'] == tag)
            for v in fixed:
                c = d['check']['f_' + v['label']]
                if not c.get('bitwise_equal_unfixed') or c.get('bitwise_unfixed_slots') != j['slots']:
                    row['errors'].append(v['label'] + ' all-slot bitwise equality vs unfixed')
            row['pass_'] = not row['errors']
for shape, (j, v) in selected.items():
    control('negative-' + shape, {v['label']: v.get('actual_sha256')}, negative=True)
pilot_expected = {v['label']: v.get('actual_sha256') for v in jobs[0]['variants']}
if pilot:
    pilot_expected.update({k: None for k in pilot['check'] if k not in pilot_expected})
control('pilot-determinism', pilot_expected)
(W / 'results/control-audit.json').write_text(json.dumps(dict(controls=controls, pending=control_pending), indent=2) + '\n')
print(f'{len(controls)} controls audited; {sum(not r["pass_"] for r in controls)} need attention; {len(control_pending)} pending')
import runpy
runpy.run_path(str(W / 'patches/hazard_acceptance.py'))
