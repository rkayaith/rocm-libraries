# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Select frozen casefix rows, preserving source bytes, launch arguments and SHA256."""
from pathlib import Path
import json,copy,hashlib
W=Path(__file__).resolve().parents[1]; C=W.parent/'casefix'
read=lambda p:json.loads(p.read_text())
chains=read(C/'specs/chain-manifest.json'); tables=read(C/'specs/report-table-map.json'); status=read(C/'status-table.json')
out=[]
for ci in [0,1,2,3,4,6,7,8]:
 r=copy.deepcopy(next(r for r in chains if r['case']==ci)); vm={v['label']:v for v in r['variants']}; tt=[t for t in tables if t['case']==ci]
 if ci==2:
  rr=[next(q for q in tt[0]['rows'] if q['label']=='prod'),next(q for q in tt[0]['rows'] if q['label']=='initm512_tuned')]
  rr += [q for q in tt[1]['rows'] if q['label'] not in ['b512_ref','b512_c12','prod','flydsl']]
  rr += [q for q in tt[2]['rows'] if q['label'] not in ['cont512_c18','prod','flydsl']]
 else:rr=[q for t in tt for q in t['rows'] if q['label']!='flydsl']
 # Duplicate remeasurement bases disappear in one paired set.
 seen=set();rr=[q for q in rr if not(q['label'] in seen or seen.add(q['label']))]
 if ci==0:
  rr=[q for q in rr if q['label'] not in ['m32_pss','m32_pr','m32_prs']]
  q=next(q for q in rr if q['label']=='s5_s5ds');q=copy.deepcopy(q);q['original_description']='+ partial-store-scope + staged-packed-sum + scale-preload + five-way-split-k: plain partial stores, device-scope arrival, staged packed sums, whole scale panels, grid 200';rr[ next(i for i,z in enumerate(rr) if z['label']=='s5_s5ds')]=q
 if ci==4:
  rr=[q for q in rr if q['label'] not in ['m1792_pss','m1792_pr','m1792_prs','nt1792_p-alt']]
  rr.append(dict(label='nt1792_final',original_description='+ partial-store-scope + staged-packed-sum + scale-preload + output-store-hint: device-scope arrival, staged sums, scale panels, non-temporal partial stores',original_produced_by='hand-patched assembly'))
  rr.append(next(q for q in tt[0]['rows'] if q['label']=='nt1792_p-alt'))
 r['id']='chainset-'+r['shape'];r['path_rows']=rr;r['variants']=[copy.deepcopy(vm[q['label']]) for q in rr]
 r['final']=rr[-1]['label'];r['sustained_required']=ci in [2,3,8]
 s=next(z for z in status if z['shape']==r['shape']);r['status_final']=s['variants']['ours']
 if ci==4:
  v=dict(label='status1792',spec=s['variants']['ours']['source'].replace('ours=','status1792=',1),sha256=s['variants']['ours']['sha256'],kind='hand-patched assembly');r['variants'].append(v)
 # Read casefix modifications directly through read-only /prototypes.
 for v in r['variants']:v['spec']=v['spec'].replace('/workspace/kernels/','/prototypes/round8/casefix/kernels/').replace('cap=results/cap/','cap=/workspace/results/cap/')
 r['frozen_manifest_sha256']=hashlib.sha256((C/'specs/chain-manifest.json').read_bytes()).hexdigest()
 out.append(r)
(W/'specs/merged-manifest.json').write_text(json.dumps(out,indent=2)+'\n')
print([(r['shape'],len(r['variants']),r['final']) for r in out])
