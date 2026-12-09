# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Prepare own CPU environment; add physical GPU 5 only after smalltile completes."""
from pathlib import Path
import subprocess as sp,json,shutil,sys,time
R=Path('/dev/shm/rkayaith-unbundle2-20261209');S=Path('/dev/shm/rkayaith-mi355prep-20261207');W=R/'workspace'
assert shutil.disk_usage('/').free>=50*2**30
mode=sys.argv[1]
if mode=='cpu':
 for x in ['venv','prototypes']:(R/x).mkdir(parents=True,exist_ok=False)
 for n in ['patches','asmlab']:shutil.copytree(S/'workspace'/n,W/n,dirs_exist_ok=True)
 for n in ['drivers','specs','results','kernels']:(W/n).mkdir(exist_ok=True)
 for n in ['install_environment.py','audit_source.py']:shutil.copyfile(S/'workspace/drivers'/n,W/'drivers'/n)
 for n in ['full-ci-file-manifest.json','full-ci-download-checksums.json','python-packages.json','aiter-source-reference.json','aiter-source-reference-hashes.json']:shutil.copyfile(S/'workspace/specs'/n,W/'specs'/n)
 c='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-unbundle2-cpu';devargs=[]
else:
 assert mode in ['gpu5','gpu6']; gpu=int(mode[-1])
 assert not any('mt16trim' in x for x in sp.check_output(['docker','ps','--format','{{.Names}}'],text=True).splitlines()), 'mt16trim containers still running'
 dev=next(d for d in json.loads(sp.check_output(['amd-smi','list','--json'])) if int(d['gpu'])==gpu);bdf=dev['bdf'];assert bdf=={5:'0000:95:00.0',6:'0000:e5:00.0'}[gpu];pci=Path('/sys/bus/pci/devices')/bdf
 assert int((pci/'gpu_busy_percent').read_text())==0
 assert int((pci/'mem_info_vram_used').read_text())<400000000
 state=json.loads(sp.check_output(['amd-smi','process','-g',str(gpu),'--json']))
 assert all(p['process_info']['memory_usage']['vram_mem']['value']==0 for d in state for p in d.get('process_list',[]) if isinstance(p.get('process_info'),dict))
 nodes=[]
 for p in Path('/sys/class/kfd/kfd/topology/nodes').glob('*/properties'):
  d=dict(x.split()[:2] for x in p.read_text().splitlines())
  if int(d.get('location_id',-1))==int(bdf[5:7]+bdf[8:10],16):nodes.append(d)
 assert len(nodes)==1;uuid='GPU-'+format(int(nodes[0]['unique_id']),'016x')
 drm=list((pci/'drm').iterdir());cards=[p.name for p in drm if p.name.startswith('card')];renders=[p.name for p in drm if p.name.startswith('render')];assert len(cards)==len(renders)==1
 devargs=['--device','/dev/kfd','--device','/dev/dri/'+cards[0],'--device','/dev/dri/'+renders[0],'-e','ROCR_VISIBLE_DEVICES='+uuid,'-e','HIP_VISIBLE_DEVICES=0','-e','ROUND7_PRIMARY_GPU='+str(gpu)]
 c='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-unbundle2-gpu'+str(gpu)
 (W/f'results/gpu{gpu}-resource.json').write_text(json.dumps(dict(gpu=gpu,bdf=bdf,uuid=uuid,container=c,workspace=str(W),idle_state=state,authorization_end='2026-12-09T23:15:00Z'),indent=2)+'\n')
cmd=['docker','create','--name',c,'--user','root','--label','workspace=aiter-custom-hipblaslt-image','--label','task=round8/unbundle2',*devargs,'--group-add','video','--group-add','render','--ipc=host','--security-opt','seccomp=unconfined']
for a,b in [(W,'/workspace'),(R/'venv','/venv'),(S/'venv/archives','/venv/archives:ro'),(S/'rocm','/opt/rocm:ro'),(S/'env','/env:ro'),(R/'prototypes','/prototypes:ro')]:cmd+=['-v',str(a)+':'+b]
cmd+=['-w','/workspace','sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8','sleep','infinity'];sp.run(cmd,check=True);sp.run(['docker','start',c],check=True)
if mode=='cpu':
 with (W/'results/install.log').open('w') as f:sp.Popen(['docker','exec',c,'bash','-c','set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh; echo INSTALL_DONE'],stdout=f,stderr=sp.STDOUT)
print('STARTED',c)
