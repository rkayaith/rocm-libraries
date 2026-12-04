# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Change only cache-policy tokens on the shape's live D stores; retain fallback bytes."""
import hashlib,json,re
from pathlib import Path
W=Path(__file__).resolve().parents[1]
patterns={
 '2048_5120_1152':(r'buffer_store_dwordx4 .*v195, s\[12:15\]',6),
 '512_5120_1152':(r'buffer_store_dwordx4 .*v15[78], s\[72:75\]',2),
 '512_5120_1792':(r'buffer_store_dwordx4 .*v29, s\[44:47\]',2),
 '2048_5120_1792':(r'buffer_store_dwordx4 .*v16, s\[44:47\]',8),
 '512_2048_5120':(r'buffer_store_dwordx4 .*v16, s\[44:47\]',8),
 '512_1280_8192':(r'buffer_store_dwordx4 .*v16, s\[44:47\]',8)}
audit={}
for r in json.loads((W/'specs/manifest.json').read_text()):
 sh=r['shape']; src=W/'base'/(sh+'.s'); data=src.read_bytes(); assert hashlib.sha256(data).hexdigest()==r['assembly_sha256']
 lines=data.decode().splitlines(keepends=True);pat,count=patterns[sh];sites=[i for i,l in enumerate(lines) if re.match(pat,l)]
 assert len(sites)==count,(sh,sites,count)
 audit[sh]={'base_sha256':r['assembly_sha256'],'source_revision':r['source_revision'],'source_assembly':r['source_assembly'],'base_policy':sorted({('nt' if ' nt' in lines[i] else 'plain') for i in sites}),'variants':{}}
 for policy in ['plain','nt','sc1']:
  out=lines.copy();changes=[]
  for i in sites:
   assert '//' not in lines[i] and 'sc0' not in lines[i],lines[i]
   clean=re.sub(r' (nt|sc1)(?=\s|$)','',lines[i]).rstrip('\n'); out[i]=clean+(' '+policy if policy!='plain' else '')+'\n'
   assert [t for t in lines[i].split() if t not in ('nt','sc1')]==[t for t in out[i].split() if t not in ('nt','sc1')]
   if out[i]!=lines[i]:changes.append({'line':i+1,'before':lines[i].rstrip(),'after':out[i].rstrip()})
  dst=W/'kernels'/f'{sh}-{policy}.s';dst.parent.mkdir(exist_ok=True);dst.write_text(''.join(out))
  audit[sh]['variants'][policy]={'sha256':hashlib.sha256(dst.read_bytes()).hexdigest(),'changes':changes}
(W/'results/store-audit.json').write_text(json.dumps(audit,indent=2)+'\n')
print({sh:(x['base_policy'],len(x['variants']['nt']['changes'])) for sh,x in audit.items()})
