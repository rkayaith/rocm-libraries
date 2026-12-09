# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""CPU-only audit: capture metadata, exact source/launch provenance and final stop."""
from pathlib import Path
import json,sys,subprocess as sp,os,hashlib
W=Path('/workspace');sys.path.insert(0,str(W/'patches'));import hazscan;from bare_capture import loadcap
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
manifest=json.loads((W/'specs/manifest.json').read_text());out=[]
for row in manifest:
 cap=loadcap(W/'results/cap'/('hipbmm-'+row['shape']));os.environ['HZ_SYM']=cap.meta['name']
 args=hazscan.sym_range(cap.elf,cap.meta['name']);dis=sp.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-d','--mcpu=gfx950',*args,str(cap.elf)],text=True);p=W/'kernels'/f"{row['shape']}-prod.disasm";p.write_text(dis)
 out.append(dict(shape=row['shape'],default_symbol=cap.meta['name'],default_disasm_sha256=sha(p),capture_elf_sha256=sha(cap.elf),capture_meta=cap.meta))
 os.environ.pop('HZ_SYM',None)
(W/'results/defaults.json').write_text(json.dumps(out,indent=2)+'\n')
versions={}
for name,args in [('clang',['/opt/rocm/llvm/bin/clang','--version']),('python',['python','--version']),('torch',['python','-c','import torch; print(torch.__version__)'])]:versions[name]=sp.check_output(args,text=True).strip()
versions.update(generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',ci_rocm_libraries_revision='e20e1a01de21200e6f926f13deddd8243dcd2d6c',ci_therock_revision='38faae63e02b7050279a6897528409631a50b700',aiter_revision='78f416704fa989cc9db3765bcdccc10f89e8afb8',flydsl_version='0.4.0',smalltile_artifact_revision='bd2c6db20da9f0b7f39d5fdec820d7792f702369',source_status='Frozen source files and all task modifications are identified individually by SHA256 and parent diffs in specs/lineage.json.',consumer_prefix='/opt/rocm')
(W/'results/source-state.json').write_text(json.dumps(versions,indent=2)+'\n')
print('CPU_AUDIT_DONE',len(out),flush=True)
