# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,torch,hashlib,math
w=Path(__file__).resolve().parents[1];torch.set_num_threads(1);orig=w/'inputs/first-failure.pt';d=torch.load(orig,map_location='cpu',weights_only=True);s=(slice(864,960),slice(960,992));o=d['output'][s];ref=d['reference'][s];out=[]
for p in sorted((w/'results').glob('failure-collision*replay_*-extended-collision*replay.pt')):
 q=torch.load(p,map_location='cpu',weights_only=True);z=q['output'][s];r=q['reference'][s];out.append(dict(file=str(p.relative_to(w)),tensor_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),reference_equal=torch.equal(r,ref),target_equal=torch.equal(z,o),target_bitwise_different_elements=int((z.view(torch.int16)!=o.view(torch.int16)).sum()),target_relative_difference=float((z.float()-o.float()).norm()/ref.norm()),target_relative_error=float((z.float()-r).norm()/r.norm())))
rec=dict(first_failure_tensor_sha256=hashlib.sha256(orig.read_bytes()).hexdigest(),target=dict(feature_tile=7,token_tile=9,feature_wave=2,tokens=[864,960],features=[960,992]),variants=out)
def clean(x):
 if isinstance(x,float) and not math.isfinite(x):return None
 if isinstance(x,dict):return {k:clean(v) for k,v in x.items()}
 if isinstance(x,list):return [clean(v) for v in x]
 return x
rec=clean(rec);(w/'results/collision-replay-analysis.json').write_text(json.dumps(rec,indent=2,allow_nan=False)+'\n');print(json.dumps(rec,indent=2,allow_nan=False))
