# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Removal decisions use diagnostic kernels in the final complete paired set."""
from pathlib import Path
import json,re,hashlib
W=Path('/workspace');rs=json.loads((W/'specs/manifest.json').read_text());r=next(r for r in rs if r['M']==25600);proof=[]
for label,file,parent in [('probe_lean','n25600_lean','n25600_dtv3'),('probe_copy_order','n25600_order','n25600_look'),('probe_load_spread','n25600_spro','n25600_spro')]:
 p=W/'kernels'/f'{r["shape"]}-{file}.s';s=p.read_text();base=next(v for v in r['variants'] if v['label']==parent);v=dict(base,label=label,spec=base['spec'].replace(parent+'=',label+'=',1).replace('/workspace/kernels/'+r['shape']+'-'+parent+'.s',str(p)),sha256=hashlib.sha256(s.encode()).hexdigest(),diagnostic_only=True,kernel_path=str(p.relative_to(W)),compared_to=parent);r['variants'].append(v)
 bp=W/'kernels'/f'{r["shape"]}-{parent}.s';code=lambda t:[x.split('//')[0].strip() for x in t.splitlines() if re.match(r'^(s_|v_|ds_|buffer_)',x)];proof.append(dict(label=label,parent=parent,sha256=v['sha256'],same_executable_instructions=code(s)==code(bp.read_text())))
(W/'specs/manifest.json').write_text(json.dumps(rs,indent=2)+'\n');(W/'results/removal-static.json').write_text(json.dumps(proof,indent=2)+'\n');print('REMOVAL_PROBES',proof)
