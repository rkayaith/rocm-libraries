# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import hashlib,json
W=Path('/workspace');a=json.loads((W/'specs/generator-source-audit.json').read_text());bad=[n for n,h in a['files'].items() if hashlib.sha256((W/'generator'/n).read_bytes()).hexdigest()!=h];assert not bad
out=dict(generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',checked_files=len(a['files']),working_tree_differences=bad,rows=[])
for r in json.loads((W/'specs/selected-manifest.json').read_text()):
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');h=hashlib.sha256(p.read_bytes()).hexdigest();assert h==v['sha256'];out['rows'].append(dict(shape=r['shape'],label=v['label'],sha256=h))
(W/'results/source-preflight.json').write_text(json.dumps(out,indent=2)+'\n');print('SOURCE_AUDIT_PASS',len(out['rows']))
