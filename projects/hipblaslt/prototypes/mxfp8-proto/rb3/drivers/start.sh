#!/bin/bash
set -euo pipefail
shared_root=/dev/shm/rkayaith-mi355prep-20261207
rb3_root=/dev/shm/rkayaith-rb3-20261208
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb3
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 50*2**30'
[[ $(hostname -s) == smci355-ccs-aus-n15-17 ]]
[[ ! -e $rb3_root ]]
! docker container inspect "$container" >/dev/null 2>&1
mkdir -p "$rb3_root/workspace" "$rb3_root/venv" "$rb3_root/prototypes"
cp -a "$shared_root/workspace/patches" "$shared_root/workspace/asmlab" "$rb3_root/workspace/"
rm -f "$rb3_root/workspace/asmlab/shim/libasmlab_shim.so"
mkdir -p "$rb3_root/workspace/drivers" "$rb3_root/workspace/specs" "$rb3_root/workspace/results"
cp -a "$shared_root/workspace/drivers/install_environment.py" "$rb3_root/workspace/drivers/"
cp -a "$shared_root/workspace/specs/"{full-ci-file-manifest.json,python-packages.json,aiter-source-reference-hashes.json} "$rb3_root/workspace/specs/"
uuid=$(python3 -c 'from pathlib import Path; nodes=Path("/sys/class/kfd/kfd/topology/nodes"); ds=[dict(x.split()[:2] for x in (p/"properties").read_text().splitlines()) for p in nodes.iterdir() if (p/"properties").exists()];d=[d for d in ds if d.get("location_id")==str(int("f500",16))];assert len(d)==1; print("GPU-"+format(int(d[0]["unique_id"]),"016x"))')
docker create --name "$container" --user root --label workspace=aiter-custom-hipblaslt-image --label task=round8/rb3 \
 --device /dev/kfd --device /dev/dri/card33 --device /dev/dri/renderD160 --group-add video --group-add render --ipc=host --security-opt seccomp=unconfined \
 -e ROCR_VISIBLE_DEVICES="$uuid" -e HIP_VISIBLE_DEVICES=0 -e ROUND7_PRIMARY_GPU=7 \
 -v "$rb3_root/workspace:/workspace" -v "$rb3_root/venv:/venv" -v "$shared_root/venv/archives:/venv/archives:ro" \
 -v "$shared_root/rocm:/opt/rocm:ro" -v "$shared_root/env:/env:ro" -v "$rb3_root/prototypes:/prototypes:ro" \
 -w /workspace sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8 sleep infinity
docker inspect "$container" > "$rb3_root/workspace/results/container-audit.json"
python3 - <<'PY'
import json
from pathlib import Path
r=Path('/dev/shm/rkayaith-rb3-20261208'); d=json.loads((r/'workspace/results/container-audit.json').read_text())[0]; assert d['Name']=='/rkayaith-aiter-custom-hipblaslt-image-proto-fullci-rb3';assert d['Config']['Labels']['task']=='round8/rb3';assert all(m['Source'].startswith(str(r)) for m in d['Mounts'] if m['RW'])
PY
docker start "$container"
docker exec "$container" bash -c 'set -e; python3 -m venv /venv; source patches/env.sh; python -m pip install --no-cache-dir setuptools wheel; python drivers/install_environment.py; mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash asmlab/shim/build.sh' > "$rb3_root/workspace/results/install.log" 2>&1
