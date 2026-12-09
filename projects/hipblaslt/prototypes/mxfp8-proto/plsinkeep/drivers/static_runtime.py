# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,hashlib,tempfile
import hazscan
W=Path(__file__).resolve().parents[1];out=[]
for r in json.loads((W/'specs/manifest.json').read_text()):
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');h=hashlib.sha256(p.read_bytes()).hexdigest();assert h==v['sha256']
  a=hazscan.scan(p)
  with tempfile.TemporaryDirectory() as td:
   obj=Path(td)/'kernel.o';code=Path(td)/'kernel.hsaco'
   sp.run(['/opt/rocm/llvm/bin/clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(p),'-o',str(obj)],check=True)
   sp.run(['/opt/rocm/llvm/bin/ld.lld','-shared',str(obj),'-o',str(code)],check=True)
   raw=Path(td)/'text.bin';sp.run(['/opt/rocm/llvm/bin/llvm-objcopy','--dump-section','.text='+str(raw),str(code)],check=True);text_sha256=hashlib.sha256(raw.read_bytes()).hexdigest()
  assert not a['sites'] and not a['pk_f32_invalid_opsel'],(r['shape'],v['label'])
  out.append(dict(shape=r['shape'],label=v['label'],source_sha256=h,text_sha256=text_sha256,sites=a['sites'],pk_f32_invalid_opsel=a['pk_f32_invalid_opsel']))
(W/'results/runtime-static.json').write_text(json.dumps(dict(compiler=sp.check_output(['/opt/rocm/llvm/bin/clang','--version'],text=True),rows=out),indent=2)+'\n');print('RUNTIME_STATIC_PASS',len(out))
