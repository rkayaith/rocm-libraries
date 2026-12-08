# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,hashlib,difflib
w=Path('/workspace');r=json.loads((w/'specs/manifest.json').read_text())[0];r['id']='s4trace-ring';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','mfma_priority','four_final']]
for label in ['scale-register-prefetch','scale-async-prefetch','a-ring3','a-load-lookahead']:
 if label=='a-ring3':sp.run(['python','drivers/a_ring.py'],check=True)
 if label=='a-load-lookahead':sp.run(['python','drivers/a_lookahead.py'],check=True)
 src=w/'kernels'/(label+'.s');dst=w/'kernels'/(label+'-fixed.s');sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+label+'-hazards.json'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=label.replace('-','_'),spec=f'{label.replace("-","_")}={"p" if label=="weight-preshuffle" else "plain"}:{dst}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
(w/'specs/ring-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('SCREEN_PREPARED')
