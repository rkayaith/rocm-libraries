# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Describe complete current paired sets and choose a minimal measured path."""
from pathlib import Path
import json,statistics as st
W=Path(__file__).resolve().parents[1]
med=st.median
spread=lambda x:max(x)-min(x)
results=[]
for r in json.loads((W/'specs/manifest.json').read_text()):
 files=list((W/'results').glob(r['id']+'-std-r[123].json'))
 if len(files)!=3:continue
 ds=[json.loads(p.read_text()) for p in sorted(files)]
 val=lambda k:[d['timing'][k]['median_us'] for d in ds]
 pair=lambda a,b:[x-y for x,y in zip(val(a),val(b))]
 labs=[v['label'] for v in r['variants']]
 pairs=[pair(labs[i],labs[i-1]) for i in range(1,len(labs))]+[pair(k,'flydsl') for k in labs]+[pair('kernarg_preload_loads','split_final')]
 noise=max(map(spread,pairs))
 check={}
 for name,a,b in [('remove_six','kernarg_preload_loads','current_final'),('specialized_direct','specialized_prologue','lean_epilogue'),('specialized_at_prologue_trim','prologue_trim','nospec_prologue_trim'),('specialized_at_final','kernarg_preload_loads','nospec_kernarg_preload_loads')]:
  p=pair(a,b);check[name]=dict(a=a,b=b,paired_delta_us=med(p),spread_us=spread(p),per_order=p)
 spec_noise=max(check['specialized_direct']['spread_us'],check['specialized_at_final']['spread_us'])
 keep_spec=any(c['paired_delta_us'] < -spec_noise and max(c['per_order'])<0 for c in [check['specialized_direct'],check['specialized_at_final']])
 result=dict(shape=r['shape'],gpu={1152:5,1792:6}[r['M']],noise=noise,checks=check,keep_specialized=keep_spec,specialized_comparison_noise_us=spec_noise,removal_matches=abs(check['remove_six']['paired_delta_us'])<=noise,medians={k:med(val(k)) for k in labs+['flydsl']})
 results.append(result)
print(json.dumps(results,indent=2));(W/'results/decisions.json').write_text(json.dumps(results,indent=2)+'\n')
