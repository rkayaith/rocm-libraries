# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Choose output arithmetic from completed paired evidence and record its actual chain."""
from pathlib import Path
import json, statistics as st, hashlib, difflib, shutil
w=Path(__file__).resolve().parents[1]
r=json.loads((w/'specs/final-manifest.json').read_text())[0]
assert r['id']=='s4trace-delivery'
assert 'BATCH_DONE 1' in (w/'results/output-address-batch.log').read_text()
ds=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4trace-output-address-long-r?.json'))]
assert len(ds) in (3,6)
effects=[d['timing']['output_address']['median_us']-d['timing']['lds_output']['median_us'] for d in ds]
retained=st.median(effects)<=max(effects)-min(effects)
decision=dict(paired_effect_us=effects,median_us=st.median(effects),spread_us=max(effects)-min(effects),retain=retained,rule='R6: retain improvement or slower-within-paired-spread')
(w/'specs/output-address-selection.json').write_text(json.dumps(decision,indent=2)+'\n')
if not retained:
 print('ADDRESS_OFF_PATH',decision)
 raise SystemExit(0)
shutil.copyfile(w/'specs/final-manifest.json',w/'specs/pre-address-manifest.json')
shutil.copyfile(w/'specs/final-path-lineage.json',w/'specs/pre-address-path-lineage.json')
shutil.copytree(w/'specs/path-diffs',w/'specs/pre-address-path-diffs',dirs_exist_ok=True)
r['id']='s4trace-address-delivery'
av={v['label']:v for v in json.loads((w/'specs/output-address-manifest.json').read_text())[0]['variants']}
vm={v['label']:v for v in r['variants']}
labels=[q['label'] for q in r['path_rows']]
assert labels[-2:]==['lds_output','output_nt_natural']
labels.insert(-1,'output_address')
vm['output_address']=av['output_address']
vm['output_nt_natural']=dict(av['output_address_nt'],label='output_nt_natural',spec=av['output_address_nt']['spec'].replace('output_address_nt=','output_nt_natural='))
desc={q['label']:q for q in r['path_rows']}
desc['output_address']=dict(label='output_address',description='invariant XOR output LDS addresses',produced_by='hand-patched assembly')
r['path_rows']=[desc[k] for k in labels]
r['variants']=[vm[k] for k in labels]+[vm['four_final']]
r['final']=labels[-1]
(w/'specs/final-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
previous=None;lineage=[]
for k in labels:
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
print('ADDRESS_RETAINED',decision)
