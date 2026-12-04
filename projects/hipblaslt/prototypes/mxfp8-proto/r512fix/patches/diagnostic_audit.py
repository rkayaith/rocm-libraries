# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit all six diagnostic paired orders and summarize each original comparison."""
from pathlib import Path
import json,statistics as st
W=Path(__file__).resolve().parents[1]
def load(p):return json.loads((W/p).read_text())
rows=load('specs/diagnostics.json');summary=[]
for binding in ['full','shared']:
    runs=[load(f'results/diag-{binding}-r{i}.json') for i in [1,2,3]]
    for i,h in enumerate(runs,1):
        assert load(f'results/idle/diag-{binding}-r{i}-gate.json')['pass_']
        assert h['window_method']=='sustained3s' and h['window_requested_s']>=3
        assert all(c['ok'] and c['deterministic'] for c in h['check'].values())
        assert all(h['variants'][r['tag']].get('source_sha256')==r['sha256'] for r in rows)
    for r in rows:
        if not r.get('comparison'):continue
        tag=r['tag'];base=r['comparison'];times=[h['timing'][tag]['median_us'] for h in runs];baseline=[h['timing'][base]['median_us'] for h in runs]
        deltas=[a-b for a,b in zip(times,baseline)];fly=[min(h['timing'][n]['median_us'] for n in ['flydsl','f9','f10','f12']) for h in runs];gaps=[a-b for a,b in zip(times,fly)]
        summary.append(dict(name=r['name'],binding=binding,baseline=base,baseline_us=st.median(baseline),us=st.median(times),delta_us=st.median(deltas),delta_range=[min(deltas),max(deltas)],fly_best_us=st.median(fly),gap_us=st.median(gaps),gap_range=[min(gaps),max(gaps)],original_sha256=r['original_sha256'],fixed_sha256=r['sha256'],copy_spread_us=max(abs(h['timing']['sacL']['median_us']-h['timing']['sacR']['median_us']) for h in runs)))
(W/'results/diagnostic-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
lines=['| Diagnostic | Binding | Corrected comparison row µs | Corrected diagnostic µs | Paired diagnostic − row µs (range) | FlyDSL best µs |','|---|---|---:|---:|---:|---:|']
for r in summary:lines.append(f"| {r['name']} | {r['binding']} | {r['baseline']} {r['baseline_us']:.3f} | {r['us']:.3f} | {r['delta_us']:+.3f} ({r['delta_range'][0]:+.3f} to {r['delta_range'][1]:+.3f}) | {r['fly_best_us']:.3f} |")
(W/'results/diagnostic-table.md').write_text('\n'.join(lines)+'\n');print('DIAGNOSTIC_AUDIT_PASS',flush=True)
