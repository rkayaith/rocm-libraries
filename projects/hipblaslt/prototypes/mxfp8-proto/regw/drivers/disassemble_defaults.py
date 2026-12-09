# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Archive exact fresh default kernels as text, never binaries."""
from pathlib import Path
import json,hashlib,subprocess,sys,struct
sys.path.insert(0,'/workspace/patches');sys.path.insert(0,'/workspace/asmlab/scripts');import hazscan;from lab import unbundle
W=Path('/workspace');out=[];(W/'kernels/default').mkdir(parents=True,exist_ok=True)
for r in json.loads((W/'specs/manifest.json').read_text())+json.loads((W/'specs/small-manifest.json').read_text()):
 cap=W/('results/cap/hipbmm-'+r['shape']);roles=json.loads((cap/'roles.json').read_text());y=roles['Y'];chosen=None
 for d in sorted((cap/'caps').iterdir(),key=lambda p:int(p.name)):
  ka=(d/'kernarg.bin').read_bytes()
  if any(y['ptr']<=w<y['ptr']+y['nbytes'] for w in struct.unpack_from(f'<{len(ka)//8}Q',ka)):chosen=d
 assert chosen;meta=json.loads((chosen/'meta.json').read_text());co=Path(meta['code_object'])
 if not co.exists():co=cap/'co'/co.name
 elf=unbundle(co);flags=hazscan.sym_range(elf,meta['name'])
 text=subprocess.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-d','--mcpu=gfx950',*flags,str(elf)],text=True)
 p=W/f"kernels/default/{r['shape']}.disasm";h=hashlib.sha256(elf.read_bytes()).hexdigest();p.write_text('// Exact shipped code-object SHA256: '+h+'\n// Kernel: '+meta['name']+'\n'+text)
 out.append(dict(M=r['M'],N=r['N'],K=r['K'],shape=r['shape'],kernel_name=meta['name'],elf_sha256=h,path=str(p.relative_to(W)),disassembly_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),metadata=meta))
(W/'specs/default-kernel-identity.json').write_text(json.dumps(out,indent=2)+'\n');print('DEFAULTS_DISASSEMBLED',len(out),flush=True)

for manifest in ['manifest.json','small-manifest.json']:
 p=W/'specs'/manifest;rows=json.loads(p.read_text())
 for r in rows:r['path_rows'][0]['kernel_path']=f"kernels/default/{r['shape']}.disasm"
 p.write_text(json.dumps(rows,indent=2)+'\n')
