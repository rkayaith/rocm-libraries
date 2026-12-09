# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import build_other as b
import json,copy
W=b.W;r=b.r
keep={'prod','tail_final','without_plain_store','without_trim','sepopt_final'};r['variants']=[v for v in r['variants'] if v['label'] in keep]
for label,opts in [('trim_barriers',dict(barriertrim=True)),('trim_barriers_nt',dict(barriertrim=True,nt=True)),('trim_barriers_nozero',dict(barriertrim=True,a1=0)),('trim_barriers_nt_nozero',dict(barriertrim=True,nt=True,a1=0))]:r['variants'].append(b.build(label,**opts))
r.update(id='other-v2-'+r['shape'],path_rows=[],final='trim_barriers');(W/'specs/8192-barrier-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('BARRIER_EXPERIMENT',len(r['variants']))
