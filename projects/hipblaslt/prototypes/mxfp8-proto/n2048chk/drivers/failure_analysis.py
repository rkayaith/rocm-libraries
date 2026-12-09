# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import torch,json
w=Path('/workspace');d=torch.load(w/'results/failure-epilogue_overlap.pt',weights_only=True);o=d['output'].float();ref=d['reference'];err=(o-ref).abs();bound=ref.abs()*2**-7+ref.pow(2).mean().sqrt()*2**-10;bad=err>bound;loc=bad.nonzero()
tiles=[]
for tn in range(22):
 for tm in range(9):
  b=bad[tn*96:(tn+1)*96,tm*128:(tm+1)*128];n=int(b.sum())
  if n:
   tiles.append(dict(token_tile=tn,weight_tile=tm,bad=n,per_token=b.sum(1).tolist(),per_feature=b.sum(0).tolist()))
sel=(slice(864,960),slice(960,992)); oo=o[sel];rr=ref[sel]; print('SAMPLE', oo.flatten()[:32].tolist(),rr.flatten()[:32].tolist()); print('STAT',dict(out_norm=oo.norm().item(),ref_norm=rr.norm().item(),zero=int((oo==0).sum()),nan=int(oo.isnan().sum()),cos=torch.nn.functional.cosine_similarity(oo.flatten(),rr.flatten(),dim=0).item())); r=dict(bad=int(bad.sum()),min_indices=loc.min(0).values.tolist(),max_indices=loc.max(0).values.tolist(),tiles=tiles)
(w/'results/failure-analysis.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r))
