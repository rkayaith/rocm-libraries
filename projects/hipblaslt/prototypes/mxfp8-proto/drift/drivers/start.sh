#!/bin/bash
set -euo pipefail
shared_root=/dev/shm/rkayaith-mi355prep-20261207
drift_root=/dev/shm/rkayaith-drift-20261208
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-drift
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 50*2**30'
[[ $(hostname -s) == smci355-ccs-aus-n15-17 ]]
! docker container inspect "$container" >/dev/null 2>&1
mkdir -p "$drift_root/venv"
uuid=$(python3 -c 'from pathlib import Path; p=Path("/sys/class/kfd/kfd/topology/nodes/6/properties"); d=dict(x.split()[:2] for x in p.read_text().splitlines()); assert d["location_id"] == str(int("f500",16)); print("GPU-"+format(int(d["unique_id"]),"016x"))')
docker create --name "$container" --user root --label workspace=aiter-custom-hipblaslt-image --label task=round8/drift \
 --device /dev/kfd --device /dev/dri/card33 --device /dev/dri/renderD160 --group-add video --group-add render --ipc=host --security-opt seccomp=unconfined \
 -e ROCR_VISIBLE_DEVICES="$uuid" -e HIP_VISIBLE_DEVICES=0 -e ROUND7_PRIMARY_GPU=7 \
 -v "$drift_root/workspace:/workspace" -v "$drift_root/venv:/venv" -v "$shared_root/venv/archives:/venv/archives:ro" \
 -v "$shared_root/rocm:/opt/rocm:ro" -v "$shared_root/env:/env:ro" \
 -v "$shared_root/prototypes:/frozen-prototypes:ro" \
 -v "$shared_root/workspace/results/cap:/frozen-mi355prep:ro" \
 -v /dev/shm/rkayaith-s4w1x2-20261208/venv/captures:/frozen-s4w1x2:ro \
 -v /dev/shm/rkayaith-mi355gen-20261207/venv/captures:/frozen-mi355gen:ro \
 -v /dev/shm/rkayaith-s4large2-20261208/venv/captures:/frozen-s4large2:ro \
 -w /workspace sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 sleep infinity
docker inspect "$container" > "$drift_root/workspace/results/container-audit.json"
python3 - <<'PY'
import json
from pathlib import Path
c=json.loads(Path('/dev/shm/rkayaith-drift-20261208/workspace/results/container-audit.json').read_text())[0]
assert c['Config']['Labels']['task']=='round8/drift'
assert all(m['Source'].startswith('/dev/shm/rkayaith-drift-20261208/') or not m['RW'] for m in c['Mounts'])
PY
docker start "$container"
docker exec "$container" bash -c 'set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh' > "$drift_root/workspace/results/install.log" 2>&1
