# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,subprocess as sp,shutil,sys
GPU=int(sys.argv[1]);assert GPU in [0,6]
root=Path(f'/dev/shm/rkayaith-chainfix-20261209/gpu{GPU}');shared=Path('/dev/shm/rkayaith-mi355prep-20261207');C=f'rkayaith-aiter-custom-hipblaslt-image-proto-fullci-chainfix-gpu{GPU}'
assert shutil.disk_usage('/').free>=50*2**30
assert not root.exists();assert sp.run(['docker','inspect',C],stdout=sp.DEVNULL,stderr=sp.DEVNULL).returncode
for n in ['workspace','venv','prototypes']:(root/n).mkdir(parents=True)
W=root/'workspace'
for n in ['patches','asmlab']:shutil.copytree(shared/'workspace'/n,W/n)
(W/'asmlab/shim/libasmlab_shim.so').unlink(missing_ok=True)
for n in ['drivers','specs','results','kernels']:(W/n).mkdir(exist_ok=True)
for n in ['full-ci-file-manifest.json','python-packages.json','aiter-source-reference-hashes.json']:shutil.copy2(shared/'workspace/specs'/n,W/'specs'/n)
for n in ['install_environment.py','batch.py']:shutil.copy2(Path(__file__).parent/n,W/'drivers'/n)
bus={0:'05',6:'e5'}[GPU];B=Path(f'/sys/bus/pci/devices/0000:{bus}:00.0');assert int((B/'gpu_busy_percent').read_text())==0;assert int((B/'mem_info_vram_used').read_text())<400000000
nodes=[]
for p in Path('/sys/class/kfd/kfd/topology/nodes').glob('*/properties'):
 d=dict(x.split()[:2] for x in p.read_text().splitlines())
 if d.get('location_id')==str(int(bus+'00',16)):nodes.append(d)
assert len(nodes)==1;d=nodes[0];uuid='GPU-'+format(int(d['unique_id']),'016x');card=next((B/'drm').glob('card*')).name;render='renderD'+d['drm_render_minor']
cmd=['docker','create','--name',C,'--user','root','--label','workspace=aiter-custom-hipblaslt-image','--label',f'task=round8/chainfix/gpu{GPU}','--device','/dev/kfd','--device',f'/dev/dri/{card}','--device',f'/dev/dri/{render}','--group-add','video','--group-add','render','--ipc=host','--security-opt','seccomp=unconfined','-e',f'ROCR_VISIBLE_DEVICES={uuid}','-e','HIP_VISIBLE_DEVICES=0','-e',f'ROUND7_PRIMARY_GPU={GPU}']
for src,dst,ro in [(root/'workspace','/workspace',False),(root/'venv','/venv',False),(shared/'venv/archives','/venv/archives',True),(shared/'rocm','/opt/rocm',True),(shared/'env','/env',True),(root/'prototypes','/prototypes',True)]:cmd+=['-v',f'{src}:{dst}'+(':ro' if ro else '')]
cmd+=['-w','/workspace','sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8','sleep','infinity'];sp.run(cmd,check=True)
c=json.loads(sp.check_output(['docker','inspect',C]))[0];assert c['Config']['Labels']['task']==f'round8/chainfix/gpu{GPU}';assert all(m['Source'].startswith(str(root)+'/') or m['Source'].startswith(str(shared)+'/') and not m['RW'] for m in c['Mounts']);(W/'results/container-audit.json').write_text(json.dumps(c,indent=2)+'\n')
(W/'STATUS.md').write_text(f'chainfix physical GPU {GPU}; owned container {C}; mounts audited before start.\n')
sp.run(['docker','start',C],check=True)
with (W/'results/install.log').open('w') as f:sp.run(['docker','exec',C,'bash','-c','set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh'],stdout=f,stderr=sp.STDOUT,check=True)
print('READY',GPU,flush=True)
