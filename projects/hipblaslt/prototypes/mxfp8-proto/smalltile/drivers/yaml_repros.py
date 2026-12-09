# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,os,collections,re,yaml
W=Path('/workspace');os.chdir(W);import sys;sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'));from tensilelite.Common.ValidParameters import validParameters;r=json.loads((W/'results/generation.json').read_text());groups={}
for x in r:
 if not x.get('valid'):
  # Exact rejected config is retained for every point; one YAML run per exact diagnostic verifies the frontend.
  reason=json.dumps(x.get('reject_reason'))+x.get('diagnostic','');groups.setdefault(reason,x)
out=[]
for i,(reason,x) in enumerate(groups.items()):
 p=W/x['config'];config=json.loads(p.read_text());yp=p.with_suffix('.yaml');config['WorkGroup']=[16,16,config['LocalSplitU']];parameters=dict(ForkParameters=[{k:[v]} for k,v in config.items() if k in validParameters and k!='ISA'],BenchmarkFinalParameters=[{'ProblemSizes':[{'Exact':[x['M'],x['N'],1,x['K']]}]},{'BiasTypeArgs':['B']},{'ActivationArgs':[[{'Enum':'none'}]]}]);y=dict(GlobalParameters=dict(PrintSolutionRejectionReason=True,KeepBuildTmp=True,MXScaleFormat=1),BenchmarkProblems=[[config['ProblemType'],parameters]]);yp.write_text('# Copyright Advanced Micro Devices, Inc., or its affiliates.\n# SPDX-License-Identifier: MIT\n'+yaml.safe_dump(y,sort_keys=False));p=yp;d=W/'results/yaml'/x['id'];d.parent.mkdir(exist_ok=True)
 cmd=['python','generator/projects/hipblaslt/tensilelite/tensilelite/bin/Tensile',str(p),str(d),'--gpu-targets','gfx950','--build-only']
 with d.with_suffix('.log').open('w') as f:run=sp.run(cmd,stdout=f,stderr=sp.STDOUT)
 out.append(dict(id=x['id'],reason=reason,command=cmd,returncode=run.returncode,log=str(d.with_suffix('.log').relative_to(W))));(W/'results/yaml-repros.json').write_text(json.dumps(out,indent=2)+'\n');print('YAML',i,x['id'],run.returncode,flush=True)
print('YAML_DONE',len(out),flush=True)
