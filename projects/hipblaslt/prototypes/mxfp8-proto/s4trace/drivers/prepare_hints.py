# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,hashlib,difflib
w=Path('/workspace');r=json.loads((w/'specs/ring-manifest.json').read_text())[0];r['id']='s4trace-hints';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','a_load_lookahead','four_final']]
sp.run(['python','drivers/cache_hints.py'],check=True)
sp.run(['python','drivers/a_bursts.py'],check=True)
sp.run(['python','drivers/a_vgpr_accum.py'],check=True)
for name in ['output-nt','output-sc1','a-mfma-bursts','weight-nt','a-vgpr-accum']:
 src=w/'kernels'/(name+'.s');dst=w/'kernels'/(name+'-fixed.s');sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-hazards.json'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=name.replace('-','_'),spec=f'{name.replace("-","_")}=plain:{dst}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
(w/'specs/hints-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('HINTS_PREPARED')
