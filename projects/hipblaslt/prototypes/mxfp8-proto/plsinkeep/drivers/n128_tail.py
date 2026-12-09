# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import build_other as b,json
r=b.r;W=b.W;r['variants']=[v for v in r['variants'] if v['label'] in ['prod','sepopt_final','n128_minimal']]
f=dict(nd=5,entryfill=True,cross=1,partial=1,align=True,special=True,a1=1,nt=False,lb=3,barriertrim=True,vectortrim=2,mapping=True,wide=False,readspread=False,handscales=False,minrestore=True)
for l,o in [('n128_alias',{}),('n128_alias_nocross',dict(cross=0)),('n128_alias_nopartial',dict(partial=0)),('n128_alias_noentry',dict(entryfill=False)),('n128_alias_nozero',dict(a1=0)),('n128_alias_spread',dict(readspread=True)),('n128_alias_wide',dict(wide=True)),('n128_alias_handscales',dict(handscales=True,align=False))]:r['variants'].append(b.build(l,**(f|o)))
r.update(id='other-v4-128_1280_4096',path_rows=[],final='n128_alias');(W/'specs/n128-tail.json').write_text(json.dumps([r],indent=2)+'\n');print('N128_TAIL',len(r['variants']))
