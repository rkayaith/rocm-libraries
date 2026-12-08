# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Choose one output cache-policy row from the combined-hint paired experiment."""
from pathlib import Path
import json, statistics as st, shutil, hashlib, difflib
w=Path(__file__).resolve().parents[1]
assert 'BATCH_DONE 1' in (w/'results/output-policy-batch.log').read_text()
r=json.loads((w/'specs/final-manifest.json').read_text())[0]
assert r['id']=='s4trace-address-delivery'
g=json.loads((w/'specs/output-policy-manifest.json').read_text())[0]
ds=[json.loads(p.read_text()) for p in sorted((w/'results').glob(g['id']+'-long-r?.json'))]
assert len(ds) in (3,6)
keys=['output_address_nt','output_address_sc1','output_address_sc1nt']
scores={k:st.median(d['timing'][k]['median_us']-d['timing']['output_address_nt']['median_us'] for d in ds) for k in keys}
best=min(keys,key=scores.get)
decision=dict(paired_median_vs_nt_us=scores,selected=best)
(w/'specs/output-policy-selection.json').write_text(json.dumps(decision,indent=2)+'\n')
if best=='output_address_nt':
 print('POLICY_UNCHANGED',decision)
 raise SystemExit(0)
shutil.copyfile(w/'specs/final-manifest.json',w/'specs/pre-policy-manifest.json')
shutil.copyfile(w/'specs/final-path-lineage.json',w/'specs/pre-policy-path-lineage.json')
shutil.copytree(w/'specs/path-diffs',w/'specs/pre-policy-path-diffs',dirs_exist_ok=True)
r['id']='s4trace-policy-delivery'
label={'output_address_sc1':'output_sc1_natural','output_address_sc1nt':'output_sc1nt_natural'}[best]
v=next(v for v in g['variants'] if v['label']==best)
v=dict(v,label=label,spec=v['spec'].replace(best+'=',label+'='))
r['variants']=[v if q['label']=='output_nt_natural' else q for q in r['variants']]
r['path_rows']=[dict(label=label,description='contiguous output stores: '+('sc1 nt' if best.endswith('sc1nt') else 'sc1'),produced_by='hand-patched assembly') if q['label']=='output_nt_natural' else q for q in r['path_rows']]
r['final']=label
vm={v['label']:v for v in r['variants']}
previous=None;lineage=[]
for row in r['path_rows']:
 k=row['label']
 if k=='prod':continue
 v=vm[k];p=w/v['spec'].split(':')[1].removeprefix('/workspace/')
 assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
 if previous:
  q=vm[previous];pp=w/q['spec'].split(':')[1].removeprefix('/workspace/')
  diff=w/'specs/path-diffs'/(k+'.diff');ld=w/'specs/path-diffs'/(k+'-launch.diff')
  diff.write_text(''.join(difflib.unified_diff(pp.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(pp.relative_to(w)),tofile=str(p.relative_to(w)))))
  ld.write_text(''.join(difflib.unified_diff([q['spec']+'\n'],[v['spec']+'\n'],fromfile=previous,tofile=k)))
  lineage.append(dict(label=k,parent=str(pp.relative_to(w)),parent_sha256=q['sha256'],source=str(p.relative_to(w)),sha256=v['sha256'],diff=str(diff.relative_to(w)),parent_launch=q['spec'],launch=v['spec'],launch_diff=str(ld.relative_to(w))))
 previous=k
(w/'specs/final-path-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n')
(w/'specs/final-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
print('POLICY_SELECTED',decision)
