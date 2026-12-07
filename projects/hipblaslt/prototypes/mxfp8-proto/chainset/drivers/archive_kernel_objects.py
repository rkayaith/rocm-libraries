# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Archive exact read-only kernel bytes directly in Git objects, without replay/file copies."""
from pathlib import Path
import json,sys,hashlib,base64,subprocess
if sys.argv[1]=='emit':
 w=Path(__file__).resolve().parents[1]
 seen=set()
 for r in json.loads((w/'specs/merged-manifest.json').read_text()):
  for v in r['variants']:
   h=v.get('sha256')
   if not h or h in seen or v.get('not_remeasured'):continue
   seen.add(h);p=Path(v['spec'].split('=',1)[1].split(':')[1])
   if p==Path('prod'):continue
   data=p.read_bytes();assert hashlib.sha256(data).hexdigest()==h
   print(json.dumps(dict(sha256=h,source=str(p),data=base64.b64encode(data).decode())),flush=True)
else:
 repo=Path(sys.argv[2]);w=Path(sys.argv[3]);links=json.loads((w/'specs/kernel-links.json').read_text());paths=json.loads((w/'specs/committed-kernel-paths.json').read_text());audit=[]
 for line in sys.stdin:
  r=json.loads(line);h=r['sha256']
  if h in paths:continue
  data=base64.b64decode(r['data']);assert hashlib.sha256(data).hexdigest()==h
  blob=subprocess.check_output(['git','-C',str(repo),'hash-object','-w','--stdin'],input=data).decode().strip()
  rel='projects/hipblaslt/prototypes/mxfp8-proto/chainset/kernels/exact/'+h+'.s'
  subprocess.run(['git','-C',str(repo),'update-index','--add','--cacheinfo','100644',blob,rel],check=True)
  # These files live only as the requested committed sources, not as replay copies.
  subprocess.run(['git','-C',str(repo),'update-index','--skip-worktree','--',rel],check=True)
  paths[h]=rel;links[h]='kernels/exact/'+h+'.s';audit.append(dict(source=r['source'],sha256=h,git_blob=blob,committed_path=rel,bytes=len(data)))
 (w/'specs/kernel-links.json').write_text(json.dumps(links,indent=2)+'\n');(w/'specs/committed-kernel-paths.json').write_text(json.dumps(paths,indent=2)+'\n');(w/'specs/git-source-archive.json').write_text(json.dumps(audit,indent=2)+'\n');print('ARCHIVED_GIT_OBJECTS',len(audit))
