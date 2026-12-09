# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit and stop only task-owned idle containers after both full sets finish."""
from pathlib import Path
import json,subprocess as sp,datetime,shutil
R=Path('/dev/shm/rkayaith-mt16trim-20261209');W=R/'workspace'
for gpu in [5,6]:assert 'BATCH_DONE 1' in (W/f'results/final-gpu{gpu}.log').read_text()
assert 'CPU_AUDIT_DONE 2' in (W/'results/cpu-final-audit.log').read_text()
names=['rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mt16trim-'+x for x in ['cpu','gpu5','gpu6']];audits=[]
for name in names:
 c=json.loads(sp.check_output(['docker','inspect',name]))[0]
 assert c['Config']['Labels']['workspace']=='aiter-custom-hipblaslt-image' and c['Config']['Labels']['task']=='round8/mt16trim'
 assert c['Config']['Image']=='sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8'
 mounts={m['Destination']:m for m in c['Mounts']}
 for dst,src in [('/workspace',W),('/venv',R/'venv'),('/prototypes',R/'prototypes')]:assert mounts[dst]['Source']==str(src)
 assert mounts['/opt/rocm']['Source']=='/dev/shm/rkayaith-mi355prep-20261207/rocm' and not mounts['/opt/rocm']['RW']
 top=sp.check_output(['docker','top',name,'-eo','pid,args'],text=True) if c['State']['Running'] else 'already stopped'
 assert top=='already stopped' or all(line.split(maxsplit=1)[1]=='sleep infinity' for line in top.splitlines()[1:]),top
 if '-gpu' in name:
  gpu=int(name[-1]);res=json.loads((W/f'results/gpu{gpu}-resource.json').read_text());env=dict(x.split('=',1) for x in c['Config']['Env'] if '=' in x)
  assert env['ROCR_VISIBLE_DEVICES']==res['uuid'] and env['HIP_VISIBLE_DEVICES']=='0'
 audits.append(dict(name=name,labels=c['Config']['Labels'],mounts=c['Mounts'],devices=c['HostConfig']['Devices'],top_before_stop=top))
(W/'results/container-audit.json').write_text(json.dumps(audits,indent=2)+'\n')
for name in names:
 if sp.check_output(['docker','inspect','--format','{{.State.Running}}',name],text=True).strip()=='true':sp.run(['docker','stop',name],check=True)
 assert sp.check_output(['docker','inspect','--format','{{.State.Running}}',name],text=True).strip()=='false'
gpus=[]
for gpu in [5,6]:
 res=json.loads((W/f'results/gpu{gpu}-resource.json').read_text());b=Path('/sys/bus/pci/devices')/res['bdf'];state=json.loads(sp.check_output(['amd-smi','process','-g',str(gpu),'--json']))
 busy=int((b/'gpu_busy_percent').read_text());vram=int((b/'mem_info_vram_used').read_text());assert busy==0 and vram<400000000
 assert all(p['process_info']['memory_usage']['vram_mem']['value']==0 for d in state for p in d.get('process_list',[]) if isinstance(p.get('process_info'),dict))
 gpus.append(dict(physical_gpu=gpu,bdf=res['bdf'],busy_pct=busy,vram_bytes=vram,processes=state))
result=dict(timestamp=datetime.datetime.now(datetime.timezone.utc).isoformat(),containers=names,all_stopped=True,physical_gpus=[5,6],gpus=gpus,root_free_GiB=shutil.disk_usage('/').free/2**30);assert result['root_free_GiB']>=50
(W/'results/stop-audit.json').write_text(json.dumps(result,indent=2)+'\n');print('STOP_DONE')
