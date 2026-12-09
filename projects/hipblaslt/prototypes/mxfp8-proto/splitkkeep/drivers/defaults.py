"""Record exact fresh selected-default symbol and ELF identities."""
from pathlib import Path
import json,hashlib,subprocess,sys,struct
sys.path.insert(0,'/workspace/patches');sys.path.insert(0,'/workspace/asmlab/scripts');import hazscan;from lab import unbundle
W=Path('/workspace');out=[]
for manifest in ['manifest.json','manifest32.json']:
 rows=json.loads((W/'specs'/manifest).read_text())
 for r in rows:
  cap=W/('results/cap/hipbmm-'+r['shape']);roles=json.loads((cap/'roles.json').read_text());y=roles['Y'];chosen=None
  for d in sorted((cap/'caps').iterdir(),key=lambda p:int(p.name)):
   ka=(d/'kernarg.bin').read_bytes()
   if any(y['ptr']<=w<y['ptr']+y['nbytes'] for w in struct.unpack_from(f'<{len(ka)//8}Q',ka)):chosen=d
  assert chosen;meta=json.loads((chosen/'meta.json').read_text());co=Path(meta['code_object']);co=co if co.exists() else cap/'co'/co.name;elf=unbundle(co);flags=hazscan.sym_range(elf,meta['name']);text=subprocess.check_output(['/opt/rocm/llvm/bin/llvm-objdump','-d','--mcpu=gfx950',*flags,str(elf)],text=True);p=W/r['path_rows'][0]['kernel_path'];old=p.read_text();assert meta['name'] in old,'fresh default symbol differs from the frozen default'
  h=hashlib.sha256(elf.read_bytes()).hexdigest();p.write_text('// Exact shipped code-object SHA256: '+h+'\n// Kernel: '+meta['name']+'\n'+text);v=next(v for v in r['variants'] if v['label']=='prod');v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();out.append(dict(shape=r['shape'],kernel_name=meta['name'],elf_sha256=h,source_sha256=v['sha256'],path=str(p.relative_to(W)),metadata=meta,frozen_symbol_equal=True))
 (W/'specs'/manifest).write_text(json.dumps(rows,indent=2)+'\n')
(W/'specs/default-kernel-identity.json').write_text(json.dumps(out,indent=2)+'\n');print('DEFAULTS_VERIFIED',len(out))
