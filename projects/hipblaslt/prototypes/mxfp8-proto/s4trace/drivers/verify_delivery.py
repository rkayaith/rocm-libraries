# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Independently audit paired reporting, exact timed inputs and curated ATT contents."""
from pathlib import Path
import json,re,hashlib,statistics as st,tarfile
w=Path(__file__).resolve().parents[1];r=json.loads((w/'results.json').read_text());checks=[]
for s in [*r['shapes'],*r['experiment_sets']]:
 ds=[json.loads((w/'results'/u.rsplit('/',1)[1]).read_text()) for u in s['accepted_run_urls']];previous=None
 assert len(ds)==s['orders'] and len(ds) in (3,6)
 for q in s['rows']:
  k=q['label'];assert abs(q['median_us']-st.median(d['timing'][k]['median_us'] for d in ds))<1e-9
  assert abs(q['paired_delta_vs_flydsl_us']-st.median(d['timing'][k]['median_us']-d['timing']['flydsl']['median_us'] for d in ds))<1e-9
  assert hashlib.sha256((w/q['source']).read_bytes()).hexdigest()==q['sha256']
  for d in ds:
   if k!='prod':assert d['variants'][k]['source_sha256']==q['sha256'],(s['id'],k)
   assert q['launch_spec'] in d['argv'],(s['id'],k)
  if previous:assert abs(q['paired_delta_vs_previous_us']-st.median(d['timing'][k]['median_us']-d['timing'][previous]['median_us'] for d in ds))<1e-9
  previous=k;checks.append(s['id']+':'+k)
 source=s['four_wave_kernel_url'].split('/projects/hipblaslt/prototypes/mxfp8-proto/s4trace/',1)[1]
 assert hashlib.sha256((w/source).read_bytes()).hexdigest()==s['four_wave_sha256']
 assert all(d['variants']['four_final']['source_sha256']==s['four_wave_sha256'] and s['four_wave_launch_spec'] in d['argv'] for d in ds)
 assert abs(s['final_paired_delta_vs_four_wave_us']-st.median(d['timing'][s['final_label']]['median_us']-d['timing']['four_final']['median_us'] for d in ds))<1e-9
for archive in (w/'results/profile-archives').glob('*att-*.tar.gz'):
 manifest=json.loads(archive.with_name(archive.name.removesuffix('.tar.gz')+'-manifest.json').read_text());assert manifest['selected_trace_count']==3
 with tarfile.open(archive) as tf:
  members=tf.getnames();root=members[0].split('/')[0]
  for p in manifest['raw_att']+manifest['code_books']:assert root+'/'+p in members
  for q in manifest['selected_code_objects']:
   assert hashlib.sha256(tf.extractfile(root+'/'+q['path']).read()).hexdigest()==q['sha256']
  for q in manifest['omitted_unprofiled_code_objects']:assert root+'/'+q['path'] not in members
 checks.append(archive.name)
report=(w/'RESULTS.md').read_text();base='https://github.com/rkayaith/rocm-libraries/blob/'
final=r['shapes'][0];selected=next(q for q in final['rows'] if q['label']==final['final_label'])
cfg=json.loads((w/'specs/final-profile-manifest.json').read_text())
assert cfg['label']==selected['label'] and cfg['sha256']==selected['sha256'] and cfg['spec']==selected['launch_spec']
state=json.loads((w/'results/resource-state.json').read_text())
assert state['final_att_complete'] is False
assert r['final_trace_evidence_url'] is None
checks.append('final ATT explicitly incomplete after user stop; excluded from numeric claims')
for url in re.findall(r'\]\((https://[^)]+)\)',report):
 assert url.startswith(base),url
 rel=url.split('/projects/hipblaslt/prototypes/mxfp8-proto/s4trace/',1)[1];assert (w/rel).is_file(),url
for anchor in re.findall(r'\]\(#([^)]+)\)',report):
 assert anchor=='validated-chain' or f'<a id="{anchor}"></a>' in report,anchor
checks.append('all report artifact links and optimization anchors resolve locally')
state=json.loads((w/'results/resource-state.json').read_text());assert state['container_stopped']
(w/'results/delivery-verification.json').write_text(json.dumps(dict(pass_=True,checks=checks),indent=2)+'\n');print('DELIVERY_VERIFICATION',len(checks))
