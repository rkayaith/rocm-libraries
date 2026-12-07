#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# Execute on smci355-ccs-aus-n15-17 only. Creates an independent GPU 6 container.
set -euo pipefail
shared_root=/dev/shm/rkayaith-mi355prep-20261207
gen_root=/dev/shm/rkayaith-mi355gen-20261207
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355gen
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 50*2**30'
[[ $(hostname -s) == smci355-ccs-aus-n15-17 ]]
[[ ! -e $gen_root ]]
! docker container inspect "$container" >/dev/null 2>&1
mkdir -p "$gen_root/workspace" "$gen_root/venv" "$gen_root/prototypes"
# Copy only task tooling and textual provenance; own manifests/results must be supplied by mi355gen.
cp -a "$shared_root/workspace/patches" "$shared_root/workspace/asmlab" "$gen_root/workspace/"
# Correct the audit path in an independent copy, because all caches are in the owned /venv.
sed -i 's@/workspace/cache/aiter@/venv/cache/aiter@g' "$gen_root/workspace/patches/smoke_aiter.py"
rm -f "$gen_root/workspace/asmlab/shim/libasmlab_shim.so"
mkdir -p "$gen_root/workspace/drivers" "$gen_root/workspace/specs" "$gen_root/workspace/results"
cp -a "$shared_root/workspace/drivers/install_environment.py" "$shared_root/workspace/drivers/audit_source.py" "$gen_root/workspace/drivers/"
cp -a "$shared_root/workspace/specs/"{full-ci-file-manifest.json,full-ci-download-checksums.json,python-packages.json,aiter-source-reference.json,aiter-source-reference-hashes.json} "$gen_root/workspace/specs/"
uuid=$(python3 -c 'from pathlib import Path; p=Path("/sys/class/kfd/kfd/topology/nodes/8/properties"); d=dict(x.split()[:2] for x in p.read_text().splitlines()); assert d["location_id"] == str(int("e500",16)); print("GPU-"+format(int(d["unique_id"]),"016x"))')
docker create --name "$container" --user root --label workspace=aiter-custom-hipblaslt-image --label task=round8/mi355gen \
  --device /dev/kfd --device /dev/dri/card49 --device /dev/dri/renderD176 --group-add video --group-add render --ipc=host --security-opt seccomp=unconfined \
  -e ROCR_VISIBLE_DEVICES="$uuid" -e HIP_VISIBLE_DEVICES=0 -e ROUND7_PRIMARY_GPU=6 \
  -v "$gen_root/workspace:/workspace" -v "$gen_root/venv:/venv" -v "$shared_root/venv/archives:/venv/archives:ro" \
  -v "$shared_root/rocm:/opt/rocm:ro" -v "$shared_root/env:/env:ro" -v "$gen_root/prototypes:/prototypes:ro" \
  -w /workspace sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 sleep infinity
docker inspect "$container" > "$gen_root/workspace/results/container-audit.json"
python3 - "$gen_root/workspace/results/container-audit.json" <<'AUDIT'
import json,sys
c=json.load(open(sys.argv[1]))[0]
assert c['Name']=='/rkayaith-aiter-custom-hipblaslt-image-proto-fullci-mi355gen'
assert c['Config']['Labels']['task']=='round8/mi355gen'
m={x['Destination']:x for x in c['Mounts']}
assert m['/workspace']['Source']=='/dev/shm/rkayaith-mi355gen-20261207/workspace'
assert m['/venv']['Source']=='/dev/shm/rkayaith-mi355gen-20261207/venv'
assert not m['/opt/rocm']['RW'] and not m['/env']['RW'] and not m['/venv/archives']['RW']
assert {x['PathOnHost'] for x in c['HostConfig']['Devices']}=={'/dev/kfd','/dev/dri/card49','/dev/dri/renderD176'}
AUDIT
docker start "$container"
# Wait for physical GPU 6 to be idle before the smoke workload.
while [[ $(cat /sys/bus/pci/devices/0000:e5:00.0/gpu_busy_percent) != 0 ]]; do sleep 5; done
amd-smi process -g 6 --json > "$gen_root/workspace/results/pre-smoke-gpu6-processes.json"
python3 - "$gen_root/workspace/results/pre-smoke-gpu6-processes.json" <<'IDLE'
import json,sys
for g in json.load(open(sys.argv[1])):
 for p in g.get('process_list',[]):
  q=p.get('process_info')
  if isinstance(q,dict):assert q['memory_usage']['vram_mem']['value']==0,q
IDLE
docker exec "$container" bash -c 'set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh; python patches/smoke_torch.py; python patches/smoke_aiter.py' > "$gen_root/workspace/results/install.log" 2>&1
