# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Archive exact selected MI355X shipped kernels as text with ELF hashes."""
from pathlib import Path
import json,hashlib,subprocess,sys
sys.path.insert(0,'/workspace/patches');sys.path.insert(0,'/workspace/asmlab/scripts');import hazscan;from lab import unbundle
W=Path('/workspace');out=[]
for r in json.loads((W/'specs/chain-manifest.json').read_text()):
 cap=W/f"results/cap/hipbmm-{r['shape']}";dirs=sorted((cap/'caps').iterdir(),key=lambda p:int(p.name));assert len(dirs)==1
 meta=json.loads((dirs[0]/'meta.json').read_text());co=Path(meta['code_object'])
 if not co.exists():co=cap/'co'/co.name
 elf=unbundle(co);flags=hazscan.sym_range(elf,meta['name']);text=subprocess.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-d','--mcpu=gfx950',*flags,str(elf)],text=True)
 p=W/f"kernels/default-{r['shape']}.disasm";h=hashlib.sha256(elf.read_bytes()).hexdigest();p.write_text('// Exact shipped code-object SHA256: '+h+'\n// Kernel: '+meta['name']+'\n'+text)
 out.append(dict(M=r['M'],N=r['N'],K=r['K'],kernel_name=meta['name'],elf_sha256=h,source=str(p.relative_to(W)),disassembly_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),metadata=meta))
(W/'specs/default-kernel-identity.json').write_text(json.dumps(out,indent=2)+'\n');print('DEFAULTS_DISASSEMBLED',flush=True)
