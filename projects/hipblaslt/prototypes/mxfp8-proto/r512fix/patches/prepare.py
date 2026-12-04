# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Create only read-only input links and small frozen launch/hash manifests."""
from pathlib import Path
import json,shutil,hashlib,os
R=Path('/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7'); W=R/'r512fix'
assert shutil.disk_usage('/').free>=100*2**30,'PAUSED_DISK_LT_100_GIB'
(W/'patches').mkdir(exist_ok=True);(W/'specs').mkdir(exist_ok=True);(W/'results/guard').mkdir(parents=True,exist_ok=True)
for p in W.glob('*.py'):shutil.move(str(p),W/'patches'/p.name)
rows=[]
def link(dst,target):
 if dst.is_symlink():assert os.readlink(dst)==target,(dst,target)
 else:
  assert not dst.exists(),dst
  dst.symlink_to(target)
def add(tag,sh,src,spec,kind):
 fields=(spec.split('=',1)[1] if '=' in spec.split(':')[0] else spec).split(':');p=R/src/fields[1];dst=W/'kernels'/src/fields[1];dst.parent.mkdir(parents=True,exist_ok=True);link(dst,"/prototypes/round7/"+str(p.relative_to(R)));fields[1]=str(dst.relative_to(W)); digest=hashlib.sha256(p.read_bytes()).hexdigest()
 if not any(r['shape']==sh and r['sha256']==digest and r['spec'].split(':')[2:]==fields[2:] for r in rows):rows.append(dict(tag=tag,shape=sh,spec=tag+'='+':'.join(fields),source=str(p),sha256=digest,kind=kind))
for r in json.loads((R/'retime48b/specs/manifest.json').read_text()):add('status_'+r['shape'],r['shape'],'retime48b',r['ours_spec'],'status')
for r in json.loads((R/'nt2048/specs/finals.json').read_text()):add('nt_'+r['shape'],r['shape'],'nt2048',r['selected_spec'],'status-final')
for line in (R/'hazsweep/specs/oob.txt').read_text().splitlines():
 if line.strip() and not line.startswith('#'):
  tag,sh,spec=line.split();add(tag,sh,'hazsweep',spec,'earlier-chain-final' if tag.startswith('fin_') else 'chain512')
# All actual chain rows, including bases before the first hazard-sweep row.
for name in ['t48-fix','t48-dtv','t48-dl']:
 add('route_'+name.replace('-','_'),'512_5120_1152','route512',f'p:kernels/{name}.s:198:0x40010006:info0=1','chain512')
for r in rows:
 if r['kind']=='chain512' and 'route512' in r['source'] or r['tag'].startswith('align_'):
  f=r['spec'].split(':');
  if len(f)==4:f.append('info0=1')
  elif 'info0=' not in f[4]:f[4]+=',info0=1'
  r['spec']=':'.join(f)
for sh in set(r['shape'] for r in rows):
 src=R/'retime48b/results/cap'/('hipbmm-'+sh)
 if not src.exists():src=R/'coverage/results/cap'/('hipbmm-'+sh)
 assert src.exists(),src
 (W/'results/cap').mkdir(parents=True,exist_ok=True)
 link(W/'results/cap'/src.name,'/prototypes/round7/'+str(src.relative_to(R)))
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
print('MATERIALIZED',len(rows),flush=True)
