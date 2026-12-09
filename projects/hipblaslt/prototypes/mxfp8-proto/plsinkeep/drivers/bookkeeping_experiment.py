# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import build_other as b
import json
r=b.r;r['variants']=[v for v in r['variants'] if v['label'] in {'prod','sepopt_final','epilogue_trim_final'}]
r['variants'].append(b.build('bookkeeping_final',vectortrim=True,barriertrim=True,nt=True))
r.update(id='other-v4-32_1280_8192',path_rows=[],final='bookkeeping_final');(b.W/'specs/8192-bookkeeping-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('BOOKKEEPING_EXPERIMENT',len(r['variants']))
