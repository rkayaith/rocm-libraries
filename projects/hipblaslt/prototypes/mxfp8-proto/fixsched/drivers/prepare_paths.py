# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build schedule dependency controls and two consistent final-path candidates.

Run prepare.py and prepare_small.py first. No timing-ledger rows are folded:
the ring is emitted as one source kernel, and entry/window alternatives are
separate complete kernels in the paired set.
"""
from pathlib import Path
import hashlib, json, difflib, re
from project import fastsplit
import hazscan

W = Path(__file__).resolve().parents[1]
sha = lambda s: hashlib.sha256(s.encode()).hexdigest()
for manifest_name, lineage_name in [('manifest.json', 'lineage.json'), ('small-manifest.json', 'small-lineage.json')]:
    rows = json.loads((W/'specs'/manifest_name).read_text())
    lineage = json.loads((W/'specs'/lineage_name).read_text())
    for r in rows:
        r['id'] = 'fixsched-'+r['shape']
        def source(label):
            return (W/'kernels'/f'{r["shape"]}-{label}.s').read_text()
        def put(label, text, template_label, parent_label, description):
            parent = source(parent_label)
            p = W/'kernels'/f'{r["shape"]}-{label}.s'
            p.write_text(text)
            if hazscan.scan(p)['sites']:
                raw = p.with_suffix('.raw.s'); raw.write_text(text)
                hazscan.fix(raw, p)
            assert not hazscan.scan(p)['sites']
            text = p.read_text()
            template = next(v for v in r['variants'] if v['label']==template_label)
            parts = template['spec'].split(':'); parts[0] = label+'='+parts[0].split('=')[1]
            parts[1] = '/workspace/kernels/'+p.name
            r['variants'].append(dict(label=label, spec=':'.join(parts), sha256=sha(text)))
            diff = p.with_suffix('.diff')
            diff.write_text(''.join(difflib.unified_diff(parent.splitlines(True), text.splitlines(True), fromfile=parent_label, tofile=label)))
            rec = dict(shape=r['shape'], label=label, path=str(p.relative_to(W)), sha256=sha(text), parent_sha256=sha(parent), diff=str(diff.relative_to(W)), generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05', description=description)
            lineage.append(rec)
            return dict(label=label, description=description, produced_by='hand-patched assembly', kernel_path=rec['path'])

        # Keep the generated dispatch/bridge of fixed_rolled, and replace its
        # serial rolled body by the ring's all-K issue/read/MFMA body. The fast
        # setup before accumulator initialization is byte-identical to the
        # fixed generic setup. This isolates specialization on the ring.
        gp, gf, ga = fastsplit(source('fixed_rolled'))
        rp, rf, ra = fastsplit(source('ring'))
        anchor = 'v_accvgpr_write acc0, 0'
        generic_ring = gp+gf[:gf.index(anchor)]+rf[rf.index(anchor):]+ga
        for key in ['amdhsa_group_segment_fixed_size', 'group_segment_fixed_size']:
            pat = r'(\.'+key+r'\s*:?\s+)(\d+)'
            value = int(re.search(pat, source('ring'))[2])
            generic_ring = re.sub(pat, lambda m: m[1]+str(value), generic_ring)
        put('generic_ring', generic_ring, 'ring', 'fixed_rolled', 'Dependency check: generated dispatch and tile setup with the same all-K operand ring, unrolled MFMA body and stock epilogue')
        # The actual chain kernel is re-emitted directly by prepare*.py as
        # ring. Its parent diff now identifies the true preceding chain row.
        r['path_rows'] = [q for q in r['path_rows'] if q['label'] not in ['fixed_rolled', 'specialized', 'unroll']]
        ring_row = next(q for q in r['path_rows'] if q['label']=='ring')
        ring_row['description'] = 'lds-ring: specialized whole-K schedule, one unrolled 256-K body per tile, and all K tiles of both operands/scales in distinct LDS stages; generated LDS weights and stock epilogue'
        ring_parent = r['path_rows'][r['path_rows'].index(ring_row)-1]['label']
        put('ring_step', source('ring'), 'ring', ring_parent, ring_row['description'])
        ring_row.update(label='ring_step', kernel_path=f'kernels/{r["shape"]}-ring_step.s')
        r['schedule_controls'] = ['fixed_rolled', 'specialized', 'unroll', 'generic_ring', 'ring']
        if r['N']==32 and r['K']==1280:
            initial = r['path_rows'][:next(i for i,q in enumerate(r['path_rows']) if q['label']=='epilogue')+1]
            labels = ['no_entry_prefetch', 'no_entry_activation']+(['no_entry_allcu'] if r['M']==4096 else [])+['no_entry_register_weights']
            for label in labels:
                x = next(x for x in lineage if x['shape']==r['shape'] and x['label']==label)
                initial.append(dict(label=label, description=x['description'], produced_by='hand-patched assembly', kernel_path=x['path']))
            combined = put('entry_window', source('weight_lookahead'), 'weight_lookahead', 'no_entry_register_weights', 'weight-prefetch-lookahead + entry-fill: final three-tile weight window with two early tiles and final activation/weight entry order')
            combined.update(requires_register_weights=True, reason='The final window schedules VGPR weight buffers; entry-fill and window tuning enter together.')
            initial.append(combined)
            r['path_rows'] = initial
            r['register_step'] = 'no_entry_register_weights'
            r['final'] = 'entry_window'
            r['entry_controls'] = ['no_entry_final', 'register_weights', 'weight_lookahead', 'entry', 'prefetch', 'activation']
        r['comparators_extra'] = list(dict.fromkeys([*r.get('comparators_extra', []), *r['schedule_controls'], *r.get('entry_controls', [])]))
    (W/'specs'/manifest_name).write_text(json.dumps(rows, indent=2)+'\n')
    (W/'specs'/lineage_name).write_text(json.dumps(lineage, indent=2)+'\n')

allrows = json.loads((W/'specs/manifest.json').read_text())+json.loads((W/'specs/small-manifest.json').read_text())
for gpu, selected in [(7, [r for r in allrows if r['N']==32 and r['K']==1280]), (2, [r for r in allrows if not(r['N']==32 and r['K']==1280)])]:
    (W/f'specs/gpu{gpu}-manifest.json').write_text(json.dumps(selected, indent=2)+'\n')
print('PATHS_PREPARED', [(r['shape'], len(r['variants'])) for r in allrows])

from lineage_paths import refresh
refresh('manifest.json', 'lineage.json')
refresh('small-manifest.json', 'small-lineage.json')
