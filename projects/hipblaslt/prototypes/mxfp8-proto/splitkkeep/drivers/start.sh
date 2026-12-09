#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
shared_root=/dev/shm/rkayaith-mi355prep-20261207
gpu=${1:?physical GPU required}
[[ $gpu == 6 ]] # Coordinator revoked GPU7; this task uses GPU6 only.
rb_root=/dev/shm/rkayaith-splitkkeep-gpu${gpu}-20261209
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-splitkkeep-gpu${gpu}
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 50*2**30'
[[ $(hostname -s) == smci355-ccs-aus-n15-17 ]]
[[ ! -e $rb_root ]]
! docker container inspect "$container" >/dev/null 2>&1
mkdir -p "$rb_root"/{workspace,venv,prototypes}
cp -a "$shared_root/workspace/patches" "$shared_root/workspace/asmlab" "$rb_root/workspace/"
rm -f "$rb_root/workspace/asmlab/shim/libasmlab_shim.so"
mkdir -p "$rb_root/workspace"/{drivers,specs,results,kernels}
cp -a "$shared_root/workspace/drivers/install_environment.py" "$shared_root/workspace/drivers/audit_source.py" "$rb_root/workspace/drivers/"
cp -a "$shared_root/workspace/specs/"{full-ci-file-manifest.json,full-ci-download-checksums.json,python-packages.json,aiter-source-reference.json,aiter-source-reference-hashes.json} "$rb_root/workspace/specs/"
node=6; bus=f5
if [[ $gpu == 5 ]]; then node=9; bus=95; fi
if [[ $gpu == 6 ]]; then node=8; bus=e5; fi
export SKK_NODE=$node SKK_BUS=$bus
uuid=$(python3 -c 'from pathlib import Path; import os; p=Path("/sys/class/kfd/kfd/topology/nodes/"+os.environ["SKK_NODE"]+"/properties"); d=dict(x.split()[:2] for x in p.read_text().splitlines()); assert d["location_id"] == str(int(os.environ["SKK_BUS"]+"00",16)); print("GPU-"+format(int(d["unique_id"]),"016x"))')
render=$(cat /sys/class/kfd/kfd/topology/nodes/$node/properties | awk '$1=="drm_render_minor" {print $2}')
card=$(basename /sys/bus/pci/devices/0000:$bus:00.0/drm/card*)
docker create --name "$container" --user root --label workspace=aiter-custom-hipblaslt-image --label task=round8/splitkkeep/gpu${gpu} \
 --device /dev/kfd --device "/dev/dri/$card" --device "/dev/dri/renderD$render" --group-add video --group-add render --ipc=host --security-opt seccomp=unconfined \
 -e ROCR_VISIBLE_DEVICES="$uuid" -e HIP_VISIBLE_DEVICES=0 -e ROUND7_PRIMARY_GPU="$gpu" \
 -v "$rb_root/workspace:/workspace" -v "$rb_root/venv:/venv" -v "$shared_root/venv/archives:/venv/archives:ro" \
 -v "$shared_root/rocm:/opt/rocm:ro" -v "$shared_root/env:/env:ro" -v "$rb_root/prototypes:/prototypes:ro" \
 -w /workspace sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 sleep infinity
docker inspect "$container" > "$rb_root/workspace/results/container-audit.json"
python3 - "$rb_root" "$container" "$gpu" <<'PY'
import json,sys
from pathlib import Path
r,c,g=sys.argv[1:];d=json.loads((Path(r)/'workspace/results/container-audit.json').read_text())[0]
assert d['Config']['Labels']['task']=='round8/splitkkeep/gpu'+g
assert all(m['Source'].startswith(r+'/') or m['Source'].startswith('/dev/shm/rkayaith-mi355prep-20261207/') and not m['RW'] for m in d['Mounts'])
PY
docker start "$container"
docker exec "$container" bash -c 'set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh' > "$rb_root/workspace/results/install.log" 2>&1
