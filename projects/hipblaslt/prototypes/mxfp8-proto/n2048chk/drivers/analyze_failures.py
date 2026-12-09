# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import torch,json,math
w=Path(__file__).resolve().parents[1];torch.set_num_threads(1);rows=[]
for p in sorted((w/'results').glob('failure-*.pt')):
 if '-extended-' not in p.name:continue
 d=torch.load(p,weights_only=True,map_location='cpu');o=d['output'].float();r=d['reference'].float();b=(o-r).abs()>r.abs()*2**-7+r.pow(2).mean().sqrt()*2**-10;b|=~o.isfinite();idx=b.nonzero();tiles=[]
 for t in range(22):
  for m in range(9):
   bb=b[t*96:(t+1)*96,m*128:(m+1)*128]
   if bb.any():
    waves=[]
    for a in range(4):
     s=(slice(t*96,min((t+1)*96,2048)),slice(m*128+a*32,m*128+(a+1)*32));oo=o[s];rr=r[s]
     if b[s].any():
      finite=oo.isfinite()&rr.isfinite();x=oo[finite].double();y=rr[finite].double();ratio=(x*y).sum()/y.square().sum();res=(x-y*ratio).norm()/y.norm()
      waves.append(dict(feature_wave=a,bad=int(b[s].sum()),nan=int(oo.isnan().sum()),inf=int(oo.isinf().sum()),best_scalar_ratio=float(ratio),relative_residual_after_scalar_fit=float(res)))
    tiles.append(dict(token_tile=t,feature_tile=m,bad=int(bb.sum()),waves=waves))
 rows.append(dict(file=str(p.relative_to(w)),bad=int(b.sum()),min_indices=idx.min(0).values.tolist() if idx.numel() else [],max_indices=idx.max(0).values.tolist() if idx.numel() else [],tiles=tiles))
def clean(x):
 if isinstance(x,float) and not math.isfinite(x):return None
 if isinstance(x,list):return [clean(v) for v in x]
 if isinstance(x,dict):return {k:clean(v) for k,v in x.items()}
 return x
(w/'results/tagged-failure-wave-analysis.json').write_text(json.dumps(clean(rows),indent=2,allow_nan=False)+'\n');print('ANALYZED',len(rows),[(r['file'],len(r['tiles'])) for r in rows])
