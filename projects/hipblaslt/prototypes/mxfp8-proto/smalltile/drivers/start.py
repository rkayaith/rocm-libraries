# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as sp,json,shutil
R=Path('/dev/shm/rkayaith-smalltile-20261209');S=Path('/dev/shm/rkayaith-mi355prep-20261207');W=R/'workspace'
assert shutil.disk_usage('/').free>=50*2**30
for g,bus in [(3,'75'),(5,'d5'),(6,'e5')]:
 # Resolve by live sysfs rather than assuming KFD/drm enumeration.
 devices=json.loads(sp.check_output(['amd-smi','list','--json']))
 print('AMD_LIST',devices,flush=True) if g==3 else None
 # GPU index ordering is supplied by amd-smi list and checked below.
 dev=next(d for d in devices if int(d['gpu'])==g);bdf=dev['bdf'];pci=Path('/sys/bus/pci/devices')/bdf
 nodes=[]
 for p in Path('/sys/class/kfd/kfd/topology/nodes').glob('*/properties'):
  d=dict(x.split()[:2] for x in p.read_text().splitlines())
  if int(d.get('location_id',-1))==int(bdf[5:7]+bdf[8:10],16):nodes.append(d)
 assert len(nodes)==1
 uuid='GPU-'+format(int(nodes[0]['unique_id']),'016x');D=R/f'gpu{g}';D.mkdir();(D/'venv').mkdir();(D/'prototypes').mkdir();gw=D/'workspace';gw.mkdir()
 for n in ['patches','asmlab']:shutil.copytree(S/'workspace'/n,gw/n)
 for n in ['drivers','specs','results']:(gw/n).mkdir(exist_ok=True)
 for n in ['install_environment.py','audit_source.py']:shutil.copyfile(S/'workspace/drivers'/n,gw/'drivers'/n)
 for n in ['full-ci-file-manifest.json','full-ci-download-checksums.json','python-packages.json','aiter-source-reference.json','aiter-source-reference-hashes.json']:shutil.copyfile(S/'workspace/specs'/n,gw/'specs'/n)
 c=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-smalltile-gpu{g}'
 drm=list((pci/'drm').iterdir());cards=[p.name for p in drm if p.name.startswith('card')];renders=[p.name for p in drm if p.name.startswith('render')];assert len(cards)==len(renders)==1
 cmd=['docker','create','--name',c,'--user','root','--label','workspace=aiter-custom-hipblaslt-image','--label','task=round8/smalltile','--device','/dev/kfd','--device','/dev/dri/'+cards[0],'--device','/dev/dri/'+renders[0],'--group-add','video','--group-add','render','--ipc=host','--security-opt','seccomp=unconfined','-e','ROCR_VISIBLE_DEVICES='+uuid,'-e','HIP_VISIBLE_DEVICES=0','-e',f'ROUND7_PRIMARY_GPU={g}']
 for a,b in [(gw,'/workspace'),(D/'venv','/venv'),(S/'venv/archives','/venv/archives:ro'),(S/'rocm','/opt/rocm:ro'),(S/'env','/env:ro'),(D/'prototypes','/prototypes:ro'),(W/'kernels','/sweep/kernels:ro')]:cmd+=['-v',str(a)+':'+b]
 cmd+=['-w','/workspace','sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8','sleep','infinity'];sp.run(cmd,check=True)
 audit=json.loads(sp.check_output(['docker','inspect',c]))[0];assert audit['Config']['Labels']['task']=='round8/smalltile';assert str(gw) in [x['Source'] for x in audit['Mounts']];(gw/'results/container.json').write_text(json.dumps(audit,indent=2)+'\n');sp.run(['docker','start',c],check=True)
 with (gw/'results/install.log').open('w') as f:sp.Popen(['docker','exec',c,'bash','-c','set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh; echo INSTALL_DONE'],stdout=f,stderr=sp.STDOUT)
 (W/'results'/f'gpu{g}-resource.json').write_text(json.dumps(dict(gpu=g,bdf=bdf,uuid=uuid,container=c,workspace=str(gw)),indent=2)+'\n')
