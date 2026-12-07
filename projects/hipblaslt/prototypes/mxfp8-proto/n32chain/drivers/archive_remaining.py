# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stream read-only sources directly to Git blobs; never make replay copies."""
from pathlib import Path
import sys,json,hashlib,base64,subprocess
if sys.argv[1]=='emit':
 for p in [Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/shortk2/kernels/n32/m4096_p2d.s'),Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/env/sources/aiter/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py')]:
  data=p.read_bytes();print(json.dumps(dict(source=str(p),sha256=hashlib.sha256(data).hexdigest(),suffix=p.suffix,data=base64.b64encode(data).decode())))
else:
 repo=Path(sys.argv[2]);w=Path(sys.argv[3]);prefix='projects/hipblaslt/prototypes/mxfp8-proto/n32chain/';links=json.loads((w/'specs/kernel-links.json').read_text());audit=[]
 for line in sys.stdin:
  r=json.loads(line);data=base64.b64decode(r.pop('data'));h=hashlib.sha256(data).hexdigest();assert h==r['sha256']
  blob=subprocess.check_output(['git','-C',str(repo),'hash-object','-w','--stdin'],input=data).decode().strip();rel='kernels/exact/'+h+r['suffix']
  subprocess.run(['git','-C',str(repo),'update-index','--add','--cacheinfo','100644',blob,prefix+rel],check=True)
  subprocess.run(['git','-C',str(repo),'update-index','--skip-worktree','--',prefix+rel],check=True)
  links[h]=rel;r.update(git_blob=blob,committed_path=prefix+rel);audit.append(r)
 (w/'specs/kernel-links.json').write_text(json.dumps(links,indent=2)+'\n');(w/'specs/git-remaining-source-archive.json').write_text(json.dumps(audit,indent=2)+'\n');print('Archived',len(audit),'read-only sources directly as Git blobs')
