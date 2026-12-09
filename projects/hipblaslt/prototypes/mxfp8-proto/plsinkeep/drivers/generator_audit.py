# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,hashlib,difflib
W=Path(__file__).resolve().parents[1];G=W/'generator';C=W/'checkout';rev='0dc576dd7fcbe34f99044e09748805557abd2e05';root='projects/hipblaslt/tensilelite/'
tree=sp.check_output(['git','ls-tree','-rz',rev,root],cwd=C)
entries={q.split(b'\t',1)[1].decode():q.split(b'\t',1)[0].split()[2].decode() for q in tree.split(b'\0') if q}
changed=[];files={};patch=[]
for rel,pid in entries.items():
 p=G/rel
 if not p.is_file():continue
 data=p.read_bytes();before=sp.check_output(['git','cat-file','blob',pid],cwd=C)
 files[rel]=hashlib.sha256(data).hexdigest()
 if data!=before:
  changed.append(dict(path=rel,base_sha256=hashlib.sha256(before).hexdigest(),sha256=files[rel]))
  try:patch.extend(difflib.unified_diff(before.decode().splitlines(True),data.decode().splitlines(True),fromfile=rev+'/'+rel,tofile='generator/'+rel))
  except UnicodeError:pass
extras=[]
for p in G.rglob('*'):
 if p.is_file() and '__pycache__' not in p.parts:
  rel=str(p.relative_to(G));files[rel]=hashlib.sha256(p.read_bytes()).hexdigest()
  if rel not in entries:extras.append(rel)
(W/'specs/generator-source-audit.json').write_text(json.dumps(dict(base_revision=rev,changed=changed,extra_files=extras,files=files),indent=2)+'\n')
(W/'specs/generator-source.diff').write_text(''.join(patch));print('GENERATOR_AUDIT',len(files),'files',len(changed),'changes',len(extras),'extras')
