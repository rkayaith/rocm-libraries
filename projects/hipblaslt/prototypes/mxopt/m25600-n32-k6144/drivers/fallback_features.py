# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Exercise optional-argument/alpha fallback through launch arguments, never assembly edits."""
import sys,runpy,json,struct,hashlib
from pathlib import Path
import torch,yaml
W=Path(__file__).resolve().parents[1]
source=sys.argv[1];out=sys.argv[2]
sys.argv=['patches/rt.py','check','results/cap/hipbmm-32_6144_25600','--out',out+'.base.json','--no-real','--v',f'probe=pc:{source}:200:0:asis=1,asisgrid=1,block=256,p32=8/0x40080010']
ns=runpy.run_path(str(W/'patches/rt.py'),run_name='__main__');v=ns['v'];ref=ns['ref'];fixture=ns['fixture']
assert str(v.source)==source
meta=yaml.safe_load(Path(source).read_text().split('.amdgpu_metadata')[1].split('.end_amdgpu_metadata')[0]);args={x['.name']:x['.offset'] for x in meta['amdhsa.kernels'][0]['.args']};print(args,flush=True)
base=bytes(v.template);records=[]
for name,fill,shape in [('scaleA',2,1),('scaleB',2,1),('bias',0,25600),('scaleAlphaVec',1,25600)]:
 field=next(k for k in args if k.lower().replace(' ','').replace('_','').removeprefix('address')==name.lower())
 tensor=torch.full((shape,),fill,dtype=torch.float32,device='cuda');v.template=bytearray(base);struct.pack_into('<Q',v.template,args[field],tensor.data_ptr())
 outs=[v.launch(i) for i in range(len(v.slots))];torch.cuda.synchronize();checks=[fixture.strict_check(o,ref*(fill if name in ('scaleA','scaleB') else 1)) for o in outs];assert all(q['ok'] for q in checks),(name,checks)
 repeats=[v.launch(0) for _ in range(20)];torch.cuda.synchronize();assert all(torch.equal(o,outs[0]) for o in repeats)
 bad=0
 for i in range(300):
  o=v.launch(i%len(v.slots));bad+=int(not torch.equal(o,outs[i%len(v.slots)]))
 assert bad==0,(name,bad);records.append(dict(field=field,nonnull=True,value=fill,slots=len(outs),checks=checks,determinism=20,stress=300,mismatches=bad));print('PASS',field,flush=True)
v.template=bytearray(base)
field=next(k for k in args if k.lower()=='alpha');struct.pack_into('<f',v.template,args[field],2.0)
outs=[v.launch(i) for i in range(len(v.slots))];torch.cuda.synchronize();checks=[fixture.strict_check(o,ref*2) for o in outs];assert all(q['ok'] for q in checks),checks
records.append(dict(field=field,value=2,slots=len(outs),checks=checks))
Path(out).write_text(json.dumps(dict(pass_=True,source=source,sha256=hashlib.sha256(Path(source).read_bytes()).hexdigest(),cases=records),indent=2)+'\n')
