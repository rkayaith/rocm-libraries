#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
r=/dev/shm/rkayaith-s4n128-20261208
s=/dev/shm/rkayaith-mi355prep-20261207
g=/dev/shm/rkayaith-mi355gen-20261207
c=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-s4n128
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 50*2**30'
[[ ! -e $r ]]
mkdir -p "$r/workspace" "$r/venv" "$r/prototypes"
cp -a "$g/workspace/patches" "$g/workspace/asmlab" "$g/workspace/generator" "$r/workspace/"
mkdir -p "$r/workspace/results" "$r/workspace/specs" "$r/workspace/drivers"
# Independent copy of installed Python packages, excluding archives, captures and JIT caches.
rsync -a --exclude archives --exclude captures --exclude cache --exclude casefix-cores "$g/venv/" "$r/venv/"
mkdir -p "$r/venv/captures"; ln -s /venv/captures "$r/workspace/results/cap"
# venv retains its container-local /venv path.
uuid=$(python3 -c 'from pathlib import Path; d=dict(x.split()[:2] for x in Path("/sys/class/kfd/kfd/topology/nodes/8/properties").read_text().splitlines()); assert d["location_id"]==str(int("e500",16)); print("GPU-"+format(int(d["unique_id"]),"016x"))')
docker create --name "$c" --user root --label workspace=aiter-custom-hipblaslt-image --label task=round8/s4n128 --device /dev/kfd --device /dev/dri/card49 --device /dev/dri/renderD176 --group-add video --group-add render --ipc=host --security-opt seccomp=unconfined -e ROCR_VISIBLE_DEVICES="$uuid" -e HIP_VISIBLE_DEVICES=0 -e ROUND7_PRIMARY_GPU=6 -v "$r/workspace:/workspace" -v "$r/venv:/venv" -v "$s/venv/archives:/venv/archives:ro" -v "$s/rocm:/opt/rocm:ro" -v "$s/env:/env:ro" -v "$r/prototypes:/prototypes:ro" -w /workspace sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 sleep infinity
docker inspect "$c" > "$r/workspace/results/container-audit.json"
python3 - "$r/workspace/results/container-audit.json" <<'PY'
import json,sys
c=json.load(open(sys.argv[1]))[0]; assert c['Config']['Labels']['task']=='round8/s4n128'; m={x['Destination']:x for x in c['Mounts']}; assert m['/workspace']['Source']=='/dev/shm/rkayaith-s4n128-20261208/workspace'; assert m['/venv']['Source']=='/dev/shm/rkayaith-s4n128-20261208/venv'; assert not m['/opt/rocm']['RW'] and not m['/env']['RW']
PY
docker start "$c"
cp -a "$s/workspace/specs/manifest.json" "$r/workspace/specs/current-manifest.json"
cp -a "$s/prototypes/." "$r/prototypes/"
echo OWN_CONTAINER_READY
