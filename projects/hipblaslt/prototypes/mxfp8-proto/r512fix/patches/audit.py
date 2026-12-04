# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compact validation, hazard-final timing and required static-site ledgers."""
from pathlib import Path
import json,statistics as st,hashlib
W=Path(__file__).resolve().parents[1]
def load(p):return json.loads((W/p).read_text())
guards=[];failed=[]
for p in sorted((W/'results/guard').glob('*.json')):
    d=json.loads(p.read_text());negative=p.stem.endswith('-negative')
    for label,c in d.get('check',{}).items():
        if not isinstance(c,dict):continue
        good=not c['ok'] if negative else c['ok'] and c['deterministic'] and c.get('stress_launches')==300 and c.get('stress_mismatches')==0
        if p.name.startswith('hazfinal-') and label=='fixed' and not negative:good &= c.get('bitwise_equal_frozen',False)
        v=d.get('variants',{}).get(label,{})
        source=Path(v.get('source','__missing__'));source=source if source.is_absolute() else W/source
        source_hash=v.get('source_sha256');superseded=bool(source_hash and source.exists() and hashlib.sha256(source.read_bytes()).hexdigest()!=source_hash)
        row=dict(record=str(p.relative_to(W)),label=label,shape=d.get('shape'),slots=d.get('slots'),negative=negative,pass_=good,check=c,source_sha256=source_hash,superseded=superseded)
        guards.append(row)
        if not good:failed.append(row)
(W/'results/guard-ledger.json').write_text(json.dumps(dict(checks=guards,failed=failed),indent=1)+'\n')

rows=[]
for r in load('specs/hazard-finals.json'):
    sh=r['shape'];runs=[]
    for i in [1,2,3]:
        p=W/f'results/hazfinal-r{i}-{sh}.json'
        if not p.exists():break
        h=json.loads(p.read_text());assert load(f'results/idle/hazfinal-r{i}-{sh}-gate.json')['pass_']
        assert h['check']['fixed']['bitwise_equal_frozen'];assert h['window_method']=='sustained3s'
        assert all(c['ok'] and c['deterministic'] for c in h['check'].values());runs.append(h)
    if len(runs)!=3:continue
    fixed=[h['timing']['fixed']['median_us'] for h in runs];frozen=[h['timing']['frozen']['median_us'] for h in runs]
    fly=[min(v['median_us'] for k,v in h['timing'].items() if k in ['flydsl','fbest'] or k.startswith('fextra')) for h in runs]
    cost=[a-b for a,b in zip(fixed,frozen)];gap=[a-b for a,b in zip(fixed,fly)]
    copy_spread=max(max(h['timing'][k]['median_us'] for k in ['sacL','fixed','sacR'])-min(h['timing'][k]['median_us'] for k in ['sacL','fixed','sacR']) for h in runs)
    rows.append(dict(shape=sh,fixed_us=st.median(fixed),fixed_range=[min(fixed),max(fixed)],frozen_us=st.median(frozen),fly_best_us=st.median(fly),fix_cost_us=st.median(cost),fix_cost_range=[min(cost),max(cost)],gap_us=st.median(gap),gap_range=[min(gap),max(gap)],frozen_sha256=r['frozen_sha256'],fixed_sha256=r['sha256'],lineage=r['fix']['lineage'],identical_fixed_copy_spread_us=copy_spread))
(W/'results/hazard-final-summary.json').write_text(json.dumps(rows,indent=2)+'\n')
lines=['| M | N | K | Frozen final µs | Hazard-fixed final µs | Paired fix cost µs (range) | FlyDSL best µs | Paired gap µs (range) |','|---:|---:|---:|---:|---:|---:|---:|---:|']
for r in rows:
    N,K,M=r['shape'].split('_');lines.append(f"| {M} | {N} | {K} | {r['frozen_us']:.3f} | {r['fixed_us']:.3f} | {r['fix_cost_us']:+.3f} ({r['fix_cost_range'][0]:+.3f} to {r['fix_cost_range'][1]:+.3f}) | {r['fly_best_us']:.3f} | {r['gap_us']:+.3f} ({r['gap_range'][0]:+.3f} to {r['gap_range'][1]:+.3f}) |")
(W/'results/hazard-final-table.md').write_text('\n'.join(lines)+'\n')

if (W/'results/static-required.json').exists():
    d=load('results/static-required.json');sites=[r for r in d['scans'] if r['sites'] or r['pk_f32_invalid_opsel']]
    lines=['# Required static hazard ledger','',f"Scanned {len(d['scans'])} distinct assembly/object-symbol inputs; {len(sites)} have sites; {len(d['issues'])} unresolved source/scan entries. The scope includes the coordinator's capped-chain manifests, uncapped RESULTS.md-linked records and chain manifests, frozen status and case-study finals, and corrected r512fix rows. Each row below identifies exact bytes by SHA256; the JSON retains row mappings and sample sites. A source with sites remains listed even if a corrected successor scans clean.",'','The scanner follows direct CFG branches and implements the gfx950 rules in hazsweep. Computed-PC branches (`s_setpc`) are not followed; warnings are retained in JSON. Zero sites is a result for those implemented rules and CFG edges. Local labels in multi-kernel code objects are restricted to the selected function, avoiding same-name labels from other kernels. The corrected ledger has no unresolved direct branch-target warnings.','', '| Source | SHA256 | Report/source rows | Sites | Rule counts |','|---|---|---|---:|---|']
    for r in sites:
        names='; '.join(sorted(set(x['record']+' / '+x['label'] for x in r['rows'])))
        counts=', '.join(k+'='+str(v) for k,v in sorted(r['counts'].items()))
        lines.append(f"| {r['path'].replace('/prototypes/round7/','').replace('/workspace/','r512fix/')} | {r['sha256']} | {names} | {r['sites']} | {counts} |")
    if d['issues']:lines.extend(['','Unresolved entries:','',*['- '+json.dumps(x,sort_keys=True) for x in d['issues']]])
    (W/'results/static-sites.md').write_text('\n'.join(lines)+'\n')
print('AUDIT',len(guards),'guard entries',len(failed),'failures',len(rows),'hazard-final timing rows',flush=True)
