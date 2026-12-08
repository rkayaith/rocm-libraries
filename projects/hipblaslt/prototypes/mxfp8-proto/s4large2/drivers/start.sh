#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
r=/dev/shm/rkayaith-s4large2-20261208
s=/dev/shm/rkayaith-mi355prep-20261207
c=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4large2
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 50*2**30'
mkdir -p "$r/venv" "$r/prototypes"
cp -a "$r/workspace/transfer/prototypes/." "$r/prototypes/"
uuid=$(python3 -c 'from pathlib import Path; d=dict(x.split()[:2] for x in Path("/sys/class/kfd/kfd/topology/nodes/6/properties").read_text().splitlines()); assert d["location_id"]==str(int("f500",16)); print("GPU-"+format(int(d["unique_id"]),"016x"))')
docker create --name "$c" --user root --label workspace=aiter-custom-hipblaslt-image --label task=round8/s4large2 --device /dev/kfd --device /dev/dri/card33 --device /dev/dri/renderD160 --group-add video --group-add render --ipc=host --security-opt seccomp=unconfined -e ROCR_VISIBLE_DEVICES="$uuid" -e HIP_VISIBLE_DEVICES=0 -e ROUND7_PRIMARY_GPU=7 -v "$r/workspace:/workspace" -v "$r/venv:/venv" -v "$s/venv/archives:/venv/archives:ro" -v "$s/rocm:/opt/rocm:ro" -v "$s/env:/env:ro" -v "$r/prototypes:/prototypes:ro" -w /workspace sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 sleep infinity
docker inspect "$c" > "$r/workspace/results/container-audit.json"
python3 - "$r/workspace/results/container-audit.json" <<'PY'
import json,sys
c=json.load(open(sys.argv[1]))[0];assert c['Config']['Labels']['task']=='round8/s4large2';m={x['Destination']:x for x in c['Mounts']};assert m['/workspace']['Source']=='/dev/shm/rkayaith-s4large2-20261208/workspace';assert m['/venv']['Source']=='/dev/shm/rkayaith-s4large2-20261208/venv';assert not m['/opt/rocm']['RW'] and not m['/env']['RW']
PY
docker start "$c"
docker exec "$c" bash -c 'set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh; python drivers/freeze.py; echo LARGE_BUILD_DONE' > "$r/workspace/results/preparation.log" 2>&1
