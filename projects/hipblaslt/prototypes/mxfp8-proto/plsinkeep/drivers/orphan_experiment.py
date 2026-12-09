# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import build_other as b
import json
W=b.W;r=b.r
r['variants']=[v for v in r['variants'] if v['label'] in {'prod','tail_final','sepopt_final'}]
for label,opts in [('orphan_final',dict(vectortrim=True,barriertrim=True,nt=True)),('orphan_plain',dict(vectortrim=True,barriertrim=True)),('orphan_nozero',dict(vectortrim=True,barriertrim=True,nt=True,a1=0)),('orphan_nobarrier',dict(vectortrim=True,nt=True))]:r['variants'].append(b.build(label,**opts))
r.update(id='other-v3-'+r['shape'],path_rows=[],final='orphan_final');(W/'specs/8192-orphan-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('ORPHAN_EXPERIMENT',len(r['variants']))
