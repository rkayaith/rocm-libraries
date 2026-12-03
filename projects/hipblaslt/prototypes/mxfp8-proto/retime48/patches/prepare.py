# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prepare a fixed, provenance-bearing best-current-kernel manifest from historical paired records."""
import json, statistics as st, re, glob, hashlib
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'retime48'
rows=json.loads((ROOT/'coverage/results/summary.json').read_text())
def specs(r):
    a=r['argv']; out={}
    for i,x in enumerate(a):
        if x=='--v': v=a[i+1]; out[v.split('=',1)[0]]=v
        elif x.startswith('--v='): v=x[4:]; out[v.split('=',1)[0]]=v
    return out
updates={
 '8192_5120_1152':('m1152big','lo1-8192_5120_1152','c8_q','d19943791fe'),
 '16384_5120_1152':('m1152big','lo1-16384_5120_1152','c16_q','d19943791fe'),
 '128_5120_1792':('m1792n128','sub-r1','pq','48764217543'),
 '512_1280_4096':('m4096mid','g1-512','n6','f6362a77562'),
 '2048_1280_4096':('m4096mid','g1-2048','m7','f6362a77562'),
 '1_6144_25600':('dec25600','fin2-r2-n1','regepi','ab569e2f048'),
 '4_6144_25600':('dec25600','fin2-r2-n4','regepi','ab569e2f048'),
}
revision_map=json.loads((OUT/'specs/source-revisions.json').read_text()) if (OUT/'specs/source-revisions.json').exists() else {}
manifest=[]
for row in rows:
    sh=row['shape']; pre='u' if (ROOT/f'coverage/results/u1-{sh}.json').exists() else 't'
    orig=[json.loads((ROOT/f'coverage/results/{pre}{i}-{sh}.json').read_text()) for i in (1,2,3)]
    src,rev='coverage','5dc9629fa93'; r=orig[0]; name=row['ours']; historical=orig
    if sh in updates:
        src,tag,name,rev=updates[sh]; r=json.loads((ROOT/f'{src}/results/{tag}.json').read_text())
        historical=[r]
    spec=specs(r)[name]; rest=spec.split('=',1)[1]; fields=rest.split(':'); assembly=fields[1]
    dst=f'kernels/{src}/{Path(assembly).name}'
    fields[1]=dst
    # Historical label names differ (fN/fsN); pool by actual kernel name.
    candidates={}
    for hr in historical:
        for label,t in hr['timing'].items():
            ck=hr['check'].get(label)
            if isinstance(ck,dict) and ck.get('kernel_name'):
                candidates.setdefault(ck['kernel_name'],[]).append(t['median_us'])
    flyname=min(candidates,key=lambda n:st.median(candidates[n])) if candidates else None
    item=dict(row,source=src,source_revision=revision_map.get(rev,rev),kernel=name,original_spec=spec,ours_spec='ours='+':'.join(fields),source_assembly=assembly,assembly=dst,
              fly_best_config=flyname,slots=orig[0]['slots'],old_delta=row['d_fly'],old_run_files=[f'coverage/results/{pre}{i}-{sh}.json' for i in (1,2,3)])
    manifest.append(item)
(OUT/'specs/manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
print('prepared',len(manifest),'shapes;',len(updates),'new finals')
