# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import build_other as b,json
r=b.r;r['variants']=[v for v in r['variants'] if v['label'] in {'prod','sepopt_final','s5120_specialized_nd5'}]
for label,opts in [('s5120_orphan',dict()),('s5120_orphan_nt',dict(nt=True)),('s5120_orphan_nozero',dict(a1=0)),('s5120_orphan_nd3',dict(nd=3))]:r['variants'].append(b.build(label,lb=6,barriertrim=True,vectortrim=True,**opts))
r.update(id='other-v2-32_2048_5120',path_rows=[],final='s5120_orphan');(b.W/'specs/5120-orphan-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
