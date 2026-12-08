#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
shared_root=/dev/shm/rkayaith-mi355prep-20261207
task_root=/dev/shm/rkayaith-rb1b-20261208
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb1b
[[ $(hostname -s) == smci355-ccs-aus-n15-17 ]]
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 50*2**30'
[[ ! -e $task_root ]]
! docker container inspect "$container" >/dev/null 2>&1
mkdir -p "$task_root"/{workspace,venv,prototypes}
cp -a "$shared_root/workspace/patches" "$shared_root/workspace/asmlab" "$task_root/workspace/"
rm -f "$task_root/workspace/asmlab/shim/libasmlab_shim.so"
mkdir -p "$task_root/workspace"/{drivers,specs,results}
cp -a "$shared_root/workspace/drivers/install_environment.py" "$task_root/workspace/drivers/"
cp -a "$shared_root/workspace/specs/"{full-ci-file-manifest.json,python-packages.json,aiter-source-reference-hashes.json} "$task_root/workspace/specs/"
uuid=$(python3 - <<'PY'
from pathlib import Path
for p in Path('/sys/class/kfd/kfd/topology/nodes').glob('*/properties'):
 d=dict(x.split()[:2] for x in p.read_text().splitlines())
 if d.get('location_id')==str(int('8500',16)):
  print('GPU-'+format(int(d['unique_id']),'016x'));break
else:raise RuntimeError('GPU4 topology not found')
PY
)
docker create --name "$container" --user root --label workspace=aiter-custom-hipblaslt-image --label task=round8/rb1b --device /dev/kfd --device /dev/dri/card41 --device /dev/dri/renderD168 --group-add video --group-add render --ipc=host --security-opt seccomp=unconfined -e ROCR_VISIBLE_DEVICES="$uuid" -e HIP_VISIBLE_DEVICES=0 -e ROUND7_PRIMARY_GPU=4 -v "$task_root/workspace:/workspace" -v "$task_root/venv:/venv" -v "$shared_root/venv/archives:/venv/archives:ro" -v "$shared_root/rocm:/opt/rocm:ro" -v "$shared_root/env:/env:ro" -v "$task_root/prototypes:/prototypes:ro" -w /workspace sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 sleep infinity
docker inspect "$container" > "$task_root/workspace/results/container-audit.json"
docker start "$container"
docker exec "$container" bash -c 'set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh' > "$task_root/workspace/results/install.log" 2>&1
