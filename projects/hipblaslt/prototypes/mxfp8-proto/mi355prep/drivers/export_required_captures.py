# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Export only the single launch writing Y needed by each frozen ABI capture."""
from pathlib import Path
import json,struct,tarfile,sys,io,hashlib
B=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201');relpaths=['round7/m4096n128/results/cap/ga2d256n4','round7/m4096n128/results/cap/gb2d256n4','round7/n2048b/results/cap/f128du256','round7/s4096/results/cap/w2n4','round7/s5120/results/cap/t512n4p2','round7/s5120/results/cap/w2n4'];ledger=[]
with tarfile.open(fileobj=sys.stdout.buffer,mode='w|gz') as tar:
 for rel in relpaths:
  root=B/rel;roles=json.loads((root/'roles.json').read_text());y=roles['Y'];selected=None
  for cap in sorted((root/'caps').iterdir(),key=lambda p:int(p.name)):
   ka=(cap/'kernarg.bin').read_bytes();words=struct.unpack_from(f'<{len(ka)//8}Q',ka)
   if any(y['ptr']<=w<y['ptr']+y['nbytes'] for w in words):selected=cap
  assert selected
  meta=json.loads((selected/'meta.json').read_text());co=root/'co'/Path(meta['code_object']).name
  files=[root/n for n in ['roles.json','info.json','ref.pt','out.pt']]+[co]+list(selected.iterdir())
  for p in files:
   if not p.is_file():continue
   name=str(p.relative_to(B));tar.add(p,arcname=name,recursive=False)
   with p.open('rb') as f:h=hashlib.file_digest(f,'sha256').hexdigest()
   ledger.append(dict(path=name,bytes=p.stat().st_size,sha256=h,selected_launch=selected.name))
 data=(json.dumps(ledger,indent=2)+'\n').encode();info=tarfile.TarInfo('required-capture-transfer.json');info.size=len(data);tar.addfile(info,io.BytesIO(data))
