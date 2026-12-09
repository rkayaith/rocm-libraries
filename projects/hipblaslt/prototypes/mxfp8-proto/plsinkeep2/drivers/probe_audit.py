# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,re,sys
W=Path('/workspace');sys.path.insert(0,str(W/'drivers'));import hazscan
records=[];rs=json.loads((W/'specs/manifest.json').read_text())
for r in rs:
 for v in r['variants']:
  if not v.get('diagnostic_only'):continue
  p=W/v['kernel_path'];h=hashlib.sha256(p.read_bytes()).hexdigest();assert h==v['sha256'];a=hazscan.scan(p);assert not a['sites'];parent=next(q for q in r['path_rows'] if q['label']==v['compared_to']);bp=W/parent['kernel_path'];code=lambda s:[x.split('//')[0].strip() for x in s.splitlines() if re.match(r'^(s_|v_|ds_|buffer_)',x)]
  records.append(dict(label=v['label'],parent=v['compared_to'],sha256=h,without_row_sha256=hashlib.sha256(bp.read_bytes()).hexdigest(),same_executable_instructions=code(p.read_text())==code(bp.read_text()),remaining_unmatched=0))
(W/'results/probe-static.json').write_text(json.dumps(records,indent=2)+'\n');print('PROBE_AUDIT_DONE',len(records))
