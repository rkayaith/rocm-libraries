# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import torch,json,sys
from pathlib import Path
sys.path.insert(0,'/workspace/patches');import fixture,aiter
fixture.setup_environment();x,w,sw=fixture.logical_inputs('probe','flydsl');xq=torch.empty_like(x,dtype=torch.float8_e4m3fn);sx=torch.empty((fixture.T,fixture.H1//32),device='cuda',dtype=torch.uint8);aiter.dynamic_per_group_scaled_quant(xq,x,sx,group_size=32,shuffle_scale=False)
xx=fixture.dequant(xq,sx).float()[864:960];ww=fixture.dequant(w,sw).float()[960:992];d=torch.load('results/failure-epilogue_overlap.pt',weights_only=True);o=d['output'][864:960,960:992].cuda().float();ref=d['reference'][864:960,960:992].cuda();res=ref-o
out=[]
for width in [32,128,256,512,1024]:
 for k in range(0,5120,width):
  v=xx[:,k:k+width]@ww[:,k:k+width].T
  out.append(dict(k=k,width=width,residual_relative=((res-v).norm()/res.norm()).item(),cos=torch.nn.functional.cosine_similarity(res.flatten(),v.flatten(),dim=0).item(),gain=(res.flatten()@v.flatten()/v.square().sum()).item()))
out.sort(key=lambda q:q['residual_relative']);p=Path('results/contribution-analysis.json');p.write_text(json.dumps(out[:15],indent=2)+'\n');print(json.dumps(out[:15]));print('REF_MATCH',((xx@ww.T-ref).norm()/ref.norm()).item())

cols=[(xx[:,k:k+32]@ww[:,k:k+32].T).flatten().cpu() for k in range(0,5120,32)]
aa=torch.stack(cols,1);yy=res.flatten().cpu();fit=torch.linalg.lstsq(aa,yy).solution;rr=yy-aa@fit
r=dict(relative_fit_residual=(rr.norm()/yy.norm()).item(),coefficients=fit.tolist(),large=[dict(k=i*32,coefficient=float(v)) for i,v in enumerate(fit) if abs(v)>.1]);Path('results/contribution-fit.json').write_text(json.dumps(r,indent=2)+'\n');print('FIT',json.dumps(r))
