# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Verify accepted paired records and emit a compact, public result artifact."""
import json
import statistics as st
import sys
from pathlib import Path

root = Path(sys.argv[1])
shapes = {'m32-1152':[1152,32,5120], 'm32-1792':[1792,32,5120], 'm128':[1152,128,5120], 's25600':[25600,32,6144], 'n2048':[1152,2048,5120]}
summary = {}
for shape, dims in shapes.items():
    runs = []
    for p in sorted(root.glob(f'{shape}-r[0-9]*.json')):
        if '.checkpoint.' in p.name:
            continue
        gate = json.loads((root/'idle'/f'{p.stem}-gate.json').read_text())
        if not gate['ok']:
            continue
        data = json.loads(p.read_text())
        timing = data.get('timing',data.get('summary'))
        checks = data.get('checks',data.get('check'))
        expected = ['final','d-alt','p-alt','both','flydsl'] if shape.startswith('m') else ['final','d-alt','flydsl']
        assert set(timing) == set(expected), (shape,timing.keys())
        output_sha = checks['final']['out_sha256']
        for label in expected:
            check = checks[label]
            assert check['ok'], (shape,label,check)
            if label != 'flydsl':
                assert check['deterministic'] and check['repeat'] == 20
                assert check['out_sha256'] == output_sha, (shape,label,check)
                if shape.startswith('m'):
                    assert not check['negative']['ok'], check
        # The final matching record also contains an explicit torch bitwise comparison.
        bitwise = all(checks[label].get('bitwise_equal_capture') for label in expected if label != 'flydsl')
        active = [s for s in gate['samples'] if s['busy'] > 0]
        telemetry = {key:{'min':min(s[key]/scale for s in active),'max':max(s[key]/scale for s in active)} for key,scale in [('power_uw',1e6),('sclk_hz',1e6),('cap_uw',1e6)]} if active else {}
        runs.append(dict(tag=p.stem,utc=data.get('utc'),slots=data['slots'],timing_us={k:v['median_us'] for k,v in timing.items()},validation=checks,bitwise_vs_final=bitwise,gate={k:gate[k] for k in ['ok','foreign_vram_max','foreign_gfx_ns_growth','flydsl_drift']},telemetry=telemetry))
    assert len(runs) >= 3, (shape,len(runs))
    assert any(r['bitwise_vs_final'] for r in runs), shape
    if shape in ('s25600','n2048'):
        negative = json.loads((root/f'{shape}-check-neg.json').read_text())
        assert all(not c['ok'] for c in negative['check'].values())
    rows = {}
    for label in runs[0]['timing_us']:
        values = [r['timing_us'][label] for r in runs]
        deltas = [r['timing_us'][label]-r['timing_us']['final'] for r in runs]
        rows[label] = dict(median_us=st.median(values),range_us=[min(values),max(values)],sd_us=st.stdev(values),paired_delta_median_us=st.median(deltas),paired_delta_range_us=[min(deltas),max(deltas)])
    summary[shape] = dict(hipblaslt_MNK=dims,pytorch_YXW=[[dims[1],dims[0]],[dims[1],dims[2]],[dims[0],dims[2]]],repeats=len(runs),rows=rows,runs=runs)
    print(shape, 'runs',len(runs))
    for label,row in rows.items():
        print(f"  {label:7s} {row['median_us']:.3f} [{row['range_us'][0]:.3f},{row['range_us'][1]:.3f}] delta {row['paired_delta_median_us']:+.3f} [{row['paired_delta_range_us'][0]:+.3f},{row['paired_delta_range_us'][1]:+.3f}]")
Path(sys.argv[2]).write_text(json.dumps(summary,indent=2)+'\n')
