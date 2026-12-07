#!/bin/bash
set -euo pipefail
root=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8
cd "$root/n32chain"
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 100*2**30'
mkdir -p results specs cache
ln -s /prototypes/round8/casefix/patches patches
ln -s /prototypes/round8/casefix/environment environment
ln -s /prototypes/round8/casefix/results/full-ci-download-checksums.json results/full-ci-download-checksums.json
ln -s /prototypes/round8/casefix/results/full-ci-file-manifest.json results/full-ci-file-manifest.json
bash "$root/casefix/patches/start_full_ci_container.sh" n32chain 5 > results/container-setup.log 2>&1
mv asmlab asmlab-env
ln -s /prototypes/round8/casefix/asmlab asmlab
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n32chain
docker exec "$container" bash -c 'mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash patches/install_python.sh' > results/python-setup.log 2>&1
docker exec "$container" bash -c 'source patches/env.sh; python patches/smoke_torch.py; python patches/smoke_aiter.py' > results/smoke.log 2>&1
