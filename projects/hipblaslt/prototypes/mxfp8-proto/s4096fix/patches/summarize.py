"""Summarize accepted GPU7 paired runs against the original report provenance."""
import json,statistics as st
from pathlib import Path
W=Path(__file__).resolve().parents[1];R=W/'results'
audit=json.loads((W.parent/'hazmap/report-audit.json').read_text())
runs={}
for batch in (8,9,10,11):
 ds=[]
 for p in sorted(R.glob(f'time-t{batch}-o*-a*.json')):
  gpath=p.with_name(p.stem+'.gate.json')
  if not gpath.exists() or not json.loads(gpath.read_text())['summary']['pass_']:continue
  ds.append(json.loads(p.read_text()))
 assert len(ds)==3,(batch,len(ds));runs[batch]=ds
base={8:'f1p3csP',9:'u_base',10:'x0',11:'y0'};summary={}
for batch,ds in runs.items():
 for label in ds[0]['timing']:
  if label in ('sac_before','sac_after','prod','flydsl') or label.startswith('fly-'):continue
  vals=[d['timing'][label]['median_us']-d['timing'][base[batch]]['median_us'] for d in ds]
  summary[label]=dict(batch=batch,baseline=base[batch],delta_us=st.median(vals),min_us=min(vals),max_us=max(vals),orders=vals,variant_us=st.median(d['timing'][label]['median_us'] for d in ds),baseline_us=st.median(d['timing'][base[batch]]['median_us'] for d in ds))
claims=[]
for c in audit['claims']:
 labels=[x['label'] for x in c['measurements'] if x['label']!=c['baseline']]
 xs=[summary[x] for x in labels];vals=[x['delta_us'] for x in xs]
 lo=min(x['min_us'] for x in xs);hi=max(x['max_us'] for x in xs)
 claims.append(dict(report_line=c['report_line'],section=c['section'],row=c['row'],old_delta=c['published_us'],labels=labels,new_min_us=lo,new_max_us=hi,new_median_min_us=min(vals),new_median_max_us=max(vals)))
(R/'paired-summary.json').write_text(json.dumps(dict(variants=summary,claims=claims),indent=2)+'\n')
lines=['| REPORT location (audited line) | Claim | Old Δ µs | New median Δ µs | New Δ range across orders µs | Conclusion changes? |','|---|---|---:|---:|---:|---|']
for c in claims:
 if 'Cache-policy' in c['row'] or 'other weight-load hints' in c['row']: conclusion='No; hints remain negligible'
 elif 'accumulators in VGPRs' in c['row']: conclusion='No; still helps, magnitude updated'
 elif 'alpha = 1' in c['row'] or 'shortened padding' in c['row']: conclusion='No; still helps'
 elif 'LDS-staged' in c['row']: conclusion='No; LDS store remains slower'
 elif 'weights without nt' in c['row']: conclusion='No; keep nt weights'
 elif 'activation loads with nt' in c['row']: conclusion='No; avoid nt activations'
 else: conclusion='No; no preload benefit in these variants'
 fmt=lambda x: '0.000' if abs(x)<0.0005 else f'{x:+.3f}'
 med=fmt(c['new_median_min_us']) if len(c['labels'])==1 else fmt(c['new_median_min_us'])+' to '+fmt(c['new_median_max_us'])
 lines.append(f"| {c['section']} ({c['report_line']}) | {c['row']} | {c['old_delta']} | {med} | {fmt(c['new_min_us'])} to {fmt(c['new_max_us'])} | {conclusion} |")
(R/'claims-table.md').write_text('\n'.join(lines)+'\n')
print('\n'.join(lines))
print('\n| Batch | Variant / baseline | Variant µs | Baseline µs | Median Δ µs | Δ range µs |\n|---|---|---:|---:|---:|---:|')
for label,s in summary.items():
 if label==s['baseline']:continue
 print(f"| t{s['batch']} | {label} / {s['baseline']} | {s['variant_us']:.3f} | {s['baseline_us']:.3f} | {s['delta_us']:+.3f} | {s['min_us']:+.3f} to {s['max_us']:+.3f} |")
