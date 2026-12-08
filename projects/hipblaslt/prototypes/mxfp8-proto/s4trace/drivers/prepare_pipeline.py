# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,hashlib,difflib
w=Path('/workspace');r=json.loads((w/'specs/manifest.json').read_text())[0];r['id']='s4trace-pipeline';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','mfma_priority','four_final']];r['variants'].insert(-1,next(v for v in json.loads((w/'specs/ring-manifest.json').read_text())[0]['variants'] if v['label']=='a_load_lookahead'))
for label in ['b-load-lookahead','pipeline-mfma-bursts','weight-scale-preload','prefetch-priority']:
 if label=='b-load-lookahead':sp.run(['python','drivers/b_lookahead.py'],check=True)
 if label=='prefetch-priority':sp.run(['python','drivers/prefetch_priority.py'],check=True)
 if label=='weight-scale-preload':sp.run(['python','drivers/weight_scale_preload.py'],check=True)
 if label=='pipeline-mfma-bursts':sp.run(['python','drivers/pipeline_bursts.py'],check=True)
 src=w/'kernels'/(label+'.s');dst=w/'kernels'/(label+'-fixed.s');sp.run(['python','patches/hazscan.py','fix',str(src),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+label+'-hazards.json'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(dst.relative_to(w)))))
 r['variants'].insert(-1,dict(label=label.replace('-','_'),spec=f'{label.replace("-","_")}={"p" if label=="weight-preshuffle" else "plain"}:{dst}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest()))
(w/'specs/pipeline-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('SCREEN_PREPARED')
