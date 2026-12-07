# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Archive the exact selected shipped kernels as textual disassembly, never ELF."""
from pathlib import Path
import json,hashlib,subprocess,sys
sys.path.insert(0,'/workspace/patches');import hazscan
W=Path('/workspace');out=[]
for m in [4096,8192]:
 cap=W/f'results/cap/hipbmm-32_1280_{m}';dirs=sorted((cap/'caps').iterdir(),key=lambda p:int(p.name));assert len(dirs)==1
 meta=json.loads((dirs[0]/'meta.json').read_text());co=Path(meta['code_object'])
 if not co.exists():co=cap/'co'/co.name
 elf=co.with_suffix(co.suffix+'.elf')
 if not elf.exists():
  candidates=list(co.parent.glob('*elf'));assert len(candidates)==1,candidates;elf=candidates[0]
 flags=hazscan.sym_range(elf,meta['name']);text=subprocess.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-d','--mcpu=gfx950',*flags,str(elf)],text=True)
 p=W/f'kernels/default-M{m}.disasm';h=hashlib.sha256(elf.read_bytes()).hexdigest();p.write_text('// Exact shipped code-object SHA256: '+h+'\n// Kernel: '+meta['name']+'\n'+text)
 out.append(dict(M=m,kernel_name=meta['name'],elf_sha256=h,source=str(p),disassembly_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),metadata=meta))
(W/'specs/default-kernel-identity.json').write_text(json.dumps(out,indent=2)+'\n');print('DEFAULTS_DISASSEMBLED',flush=True)
