# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Record and disassemble the exact native default code object selected in capture."""
from pathlib import Path
import json,struct,subprocess as sp,hashlib,sys
import lab
W=Path(__file__).resolve().parents[1];out=[]
for r in json.loads((W/(sys.argv[1] if len(sys.argv)>1 else 'specs/manifest.json')).read_text()):
 d=W/'results/cap'/('hipbmm-'+r['shape']);roles=json.loads((d/'roles.json').read_text());y=roles['Y']['ptr'];found=None
 for p in sorted((d/'caps').glob('*'),key=lambda p:int(p.name)):
  ka=(p/'kernarg.bin').read_bytes()
  if any(y<=x<y+roles['Y']['nbytes'] for x in struct.unpack_from('<'+str(len(ka)//8)+'Q',ka)):found=p
 assert found
 meta=json.loads((found/'meta.json').read_text());co=Path(meta['code_object'])
 if not co.exists():co=d/'co'/co.name
 elf=lab.unbundle(co);target=W/'kernels/default'/ (r['shape']+'.disasm');target.parent.mkdir(parents=True,exist_ok=True)
 symbol=meta.get('kernel_name',meta.get('name'))
 cmd=['/opt/rocm/llvm/bin/llvm-objdump','--disassemble','--mcpu=gfx950']
 if symbol:
  # Local branch labels also have ELF symbols. --disassemble-symbols would
  # stop at the first one; address bounds cover the whole selected kernel.
  import hazscan
  cmd+=hazscan.sym_range(elf,symbol)
 target.write_bytes(sp.check_output(cmd+[str(elf)]))
 out.append(dict(shape=r['shape'],capture_meta=meta,code_object_sha256=hashlib.sha256(co.read_bytes()).hexdigest(),gfx950_elf_sha256=hashlib.sha256(elf.read_bytes()).hexdigest(),disassembly_sha256=hashlib.sha256(target.read_bytes()).hexdigest(),disassembly=str(target.relative_to(W))))
(W/'results/native-default-audit.json').write_text(json.dumps(out,indent=2)+'\n');print('DEFAULT_AUDIT',len(out))
