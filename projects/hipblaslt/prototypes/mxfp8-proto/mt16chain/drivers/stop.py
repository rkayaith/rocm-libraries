# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Stop only the two task containers after their workloads have exited."""
from pathlib import Path
import subprocess as sp, json, shutil, datetime

R = Path('/dev/shm/rkayaith-mt16chain-20261209')
W = R / 'workspace'
assert 'BATCH_DONE 2' in (W / 'results/full-host.log').read_text()
assert 'CPU_AUDIT_DONE 2' in (W / 'results/cpu-final-audit.log').read_text()
containers = ['rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mt16chain-' + x for x in ['cpu', 'gpu5']]
audit = []
for name in containers:
    c = json.loads(sp.check_output(['docker', 'inspect', name]))[0]
    assert c['Config']['Labels']['task'] == 'round8/mt16chain'
    assert c['Config']['Labels']['workspace'] == 'aiter-custom-hipblaslt-image'
    assert c['Config']['Image'] == 'sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8'
    mounts = {m['Destination']: m for m in c['Mounts']}
    for dst, src in [('/workspace', W), ('/venv', R / 'venv'), ('/prototypes', R / 'prototypes')]:
        assert mounts[dst]['Source'] == str(src)
    assert mounts['/opt/rocm']['Source'] == '/dev/shm/rkayaith-mi355prep-20261207/rocm'
    assert not mounts['/opt/rocm']['RW']
    top = sp.check_output(['docker', 'top', name, '-eo', 'pid,args'], text=True) if c['State']['Running'] else 'already stopped'
    assert top == 'already stopped' or all(line.split(maxsplit=1)[1] == 'sleep infinity' for line in top.splitlines()[1:]), top
    if name.endswith('gpu5'):
        env = dict(x.split('=', 1) for x in c['Config']['Env'] if '=' in x)
        resource = json.loads((W / 'results/gpu5-resource.json').read_text())
        assert env['ROCR_VISIBLE_DEVICES'] == resource['uuid']
        assert env['HIP_VISIBLE_DEVICES'] == '0'
    audit.append(dict(name=name,labels=c['Config']['Labels'],mounts=c['Mounts'],devices=c['HostConfig']['Devices'],env=c['Config']['Env'],top_before_stop=top))
(W / 'results/container-audit.json').write_text(json.dumps(audit, indent=2) + '\n')
for name in containers:
    if sp.check_output(['docker', 'inspect', '--format', '{{.State.Running}}', name], text=True).strip() == 'true':
        sp.run(['docker', 'stop', name], check=True)
    assert sp.check_output(['docker', 'inspect', '--format', '{{.State.Running}}', name], text=True).strip() == 'false'
b = Path('/sys/bus/pci/devices/0000:95:00.0')
state = json.loads(sp.check_output(['amd-smi', 'process', '-g', '5', '--json']))
busy = int((b / 'gpu_busy_percent').read_text())
vram = int((b / 'mem_info_vram_used').read_text())
foreign = [p['process_info'] for d in state for p in d.get('process_list', []) if isinstance(p.get('process_info'), dict)]
assert busy == 0 and vram < 400000000
assert all(p['memory_usage']['vram_mem']['value'] == 0 for p in foreign)
result = dict(timestamp=datetime.datetime.now(datetime.timezone.utc).isoformat(),containers=containers,all_stopped=True,physical_gpu=5,bdf='0000:95:00.0',busy_pct=busy,vram_bytes=vram,processes=state,root_free_GiB=shutil.disk_usage('/').free / 2**30)
assert result['root_free_GiB'] >= 50
(W / 'results/stop-audit.json').write_text(json.dumps(result, indent=2) + '\n')
print('STOP_DONE', result['timestamp'])
