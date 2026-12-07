# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Copy only exact required text sources; never historical captures or binaries."""
from pathlib import Path
import json, hashlib, shutil, subprocess
B=Path(__file__).resolve().parents[2]; W=B/'mi355prep'; proto=W/'transfer/prototypes'; rows=[]; ledger=[]
for n in ['chainset/specs/merged-manifest.json']:
 rows.extend(json.loads((B/n).read_text()))
for n in []:
 d=json.loads((B/n/'results.json').read_text()); r=d['source_manifest']; labels={v['label'] for v in d['chain']};r['variants']=[v for v in r['variants'] if v['label'] in labels];r['id']='mi355-'+n; rows.append(r)
for r in rows:
 for v in r['variants']:
  spec=v['spec']; parts=spec.split(':'); code=parts[1]
  if code=='prod':continue
  if code.startswith('/prototypes/'):
   rel=code[len('/prototypes/'):]; src=B.parent/rel
  elif code.startswith('/workspace/'):
   task='n32chain' if r['id'].startswith('n32chain') else 'casefix'
   rel='round8/'+task+'/'+code[len('/workspace/'):]; src=B.parent/rel
  else:raise ValueError(code)
  if src.is_file(): data=src.read_bytes()
  else:
   candidates=[]
   for task in ['chainset','n32chain']:
    mapping=B/task/'specs/committed-kernel-paths.json'
    if mapping.exists() and v.get('sha256') in json.loads(mapping.read_text()): candidates.append(json.loads(mapping.read_text())[v['sha256']])
   if not candidates:
    mapping=json.loads((B/'n32chain/specs/kernel-links.json').read_text())
    if v.get('sha256') in mapping:candidates.append('projects/hipblaslt/prototypes/mxfp8-proto/n32chain/'+mapping[v['sha256']])
   assert candidates,src
   data=subprocess.check_output(['git','-C','rocm-consolidate-prototype','show','HEAD:'+candidates[0]])
  sha=hashlib.sha256(data).hexdigest(); assert sha==v.get('sha256',sha),(src,sha,v.get('sha256'))
  dest=proto/rel;dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(data)
  parts[1]='/prototypes/'+rel;v['spec']=':'.join(parts)
  ledger.append(dict(path=rel,sha256=sha))
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
(W/'specs/exact-source-transfer.json').write_text(json.dumps(ledger,indent=2)+'\n')
print(len(rows),'shapes',len(ledger),'exact kernels')
