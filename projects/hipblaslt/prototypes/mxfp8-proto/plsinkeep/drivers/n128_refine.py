# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import build_other as b
import json
W=b.W;r=b.r;r['variants']=[v for v in r['variants'] if v['label'] in ['prod','sepopt_final','n128_constantdiv','n128_constantdiv_wide','n128_constantdiv_nomap']]
flags=dict(nd=5,entryfill=True,cross=1,partial=1,align=True,special=True,a1=1,nt=False,lb=3,barriertrim=True,vectortrim=True,mapping=True,wide=False,readspread=False)
for label,extra in [('n128_noorphan',dict(vectortrim=False)),('n128_noorphan_handscales',dict(vectortrim=False,handscales=True,align=False)),('n128_minimal_noorphan',dict(vectortrim=False,minrestore=True)),('n128_minimal',dict(minrestore=True)),('n128_minimal_handscales',dict(minrestore=True,handscales=True,align=False)),('n128_trim',{}),('n128_handscales',dict(handscales=True,align=False)),('n128_noalign',dict(align=False)),('n128_handscales_nomap',dict(handscales=True,align=False,mapping=False)),('n128_handscales_wide',dict(handscales=True,align=False,wide=True)),('n128_trim_nocross',dict(cross=0)),('n128_trim_noentry',dict(entryfill=False)),('n128_trim_nopartial',dict(partial=0)),('n128_trim_lb2',dict(lb=2))]:r['variants'].append(b.build(label,**(flags|extra)))
r.update(id='other-v3-128_1280_4096',path_rows=[],final='n128_trim');(W/'specs/n128-refine.json').write_text(json.dumps([r],indent=2)+'\n');print('N128_REFINE',len(r['variants']))
