# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Archive exact frozen sources and launch metadata for the four assigned shapes."""
from pathlib import Path
import json,hashlib,subprocess,shutil
W=Path(__file__).resolve().parents[1];B=W.parent;proto=W/'transfer/prototypes';ledger=[]
rows=json.loads((B/'n32chain/specs/manifest.json').read_text())
for n in ['largen-5120x16384x2048','largen-25600x8192x6144']:
 d=json.loads((B/n/'results.json').read_text());r=d['source_manifest'];labels={v['label'] for v in d['chain']};r['variants']=[v for v in r['variants'] if v['label'] in labels];r['id']='mi355gen-'+n;r['path_rows']=[dict(label=v['label'],description=v.get('description',v['label']),produced_by='generated (TensileLite)' if v['label'] in ['prod','regen4_dtl'] else 'hand-patched assembly') for v in d['chain']];r['final']=d['chain'][-1]['label'];rows.append(r)
for r in rows:
 r['sustained_required']=False
 for v in r['variants']:
  parts=v['spec'].split(':');code=parts[1]
  if code=='prod':continue
  if code.startswith('/prototypes/'):rel=code[len('/prototypes/'):]
  elif code.startswith('/workspace/'):
   task='n32chain' if r['id'].startswith('n32chain') else 'casefix';rel='round8/'+task+'/'+code[len('/workspace/'):]
  else:raise ValueError(code)
  src=B.parent/rel
  if src.is_file():data=src.read_bytes()
  else:
   maps=[json.loads((B/t/'specs/committed-kernel-paths.json').read_text()) for t in ['chainset','n32chain'] if (B/t/'specs/committed-kernel-paths.json').exists()]
   paths=[m[v['sha256']] for m in maps if v.get('sha256') in m]
   if not paths:
    m=json.loads((B/'n32chain/specs/kernel-links.json').read_text());paths=['projects/hipblaslt/prototypes/mxfp8-proto/n32chain/'+m[v['sha256']]]
   data=subprocess.check_output(['git','-C','rocm-consolidate-prototype','show','HEAD:'+paths[0]])
  h=hashlib.sha256(data).hexdigest();assert h==v.get('sha256',h),(src,h,v.get('sha256'))
  dest=proto/rel;dest.parent.mkdir(parents=True,exist_ok=True);dest.write_bytes(data);parts[1]='/prototypes/'+rel;v['spec']=':'.join(parts);ledger.append(dict(path=rel,sha256=h))
(W/'specs/chain-manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'specs/chain-source-audit.json').write_text(json.dumps(ledger,indent=2)+'\n')
# Frozen capture/launch and paired harness; task has independent copies.
shutil.copytree(B/'casefix/patches',W/'patches',ignore=shutil.ignore_patterns('__pycache__'),dirs_exist_ok=True)
shutil.copytree(B.parent/'round7/env/asmlab',W/'asmlab',ignore=shutil.ignore_patterns('__pycache__','*.so','*.o'),dirs_exist_ok=True)
print(len(rows),'shapes',len(ledger),'exact kernels')
