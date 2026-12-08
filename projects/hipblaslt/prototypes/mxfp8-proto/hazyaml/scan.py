# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Record adjacent start-parity fix-up/MFMA sites in exact assembly bytes."""
import hashlib, json, sys
from pathlib import Path
for name in sys.argv[1:]:
 p=Path(name); lines=p.read_text().splitlines(); sites=[]
 for i,line in enumerate(lines):
  if 'v_perm_b32' not in line or 'start-parity byte fix-up' not in line:continue
  j=i+1
  while j<len(lines) and (not lines[j].strip() or lines[j].lstrip().startswith('//')):j+=1
  if j<len(lines) and lines[j].lstrip().startswith('v_mfma_scale_f32_16x16x128_f8f6f4'):
   sites.append({'perm_line':i+1,'mfma_line':j+1,'perm':line,'mfma':lines[j]})
 print(json.dumps({'source':name,'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'sites':sites},indent=2))
