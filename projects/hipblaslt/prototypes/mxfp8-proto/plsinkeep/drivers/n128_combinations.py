# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import build_other as b,json
r=b.r;W=b.W;r['variants']=[v for v in r['variants'] if v['label'] in ['prod','sepopt_final',r['final']]]
f=dict(nd=5,entryfill=True,cross=0,partial=1,align=True,special=True,a1=1,nt=False,lb=3,barriertrim=True,vectortrim=2,mapping=False,wide=False,readspread=False,handscales=False,minrestore=True)
for l,o in [('combo_linear',{}),('combo_linear_wide',dict(wide=True)),('combo_linear_noentry',dict(entryfill=False)),('combo_linear_wide_noentry',dict(wide=True,entryfill=False)),('combo_linear_wide_nopartial',dict(wide=True,partial=0)),('combo_linear_spread',dict(readspread=True)),('combo_linear_wide_spread',dict(wide=True,readspread=True)),('combo_map_wide',dict(mapping=True,wide=True)),('combo_linear_wide_lb2',dict(wide=True,lb=2)),('combo_linear_wide_nozero',dict(wide=True,a1=0))]:r['variants'].append(b.build(l,**(f|o)))
r.update(id='other-v5-128_1280_4096',path_rows=[],final='combo_linear_wide');(W/'specs/n128-combinations.json').write_text(json.dumps([r],indent=2)+'\n');print('N128_COMBINATIONS',len(r['variants']))
