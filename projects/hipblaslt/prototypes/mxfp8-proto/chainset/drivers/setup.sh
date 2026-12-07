#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
root=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8
cd "$root/chainset"
mkdir -p results specs cache
ln -s /prototypes/round8/casefix/patches patches
ln -s /prototypes/round8/casefix/environment environment
# Resolve the host-side installation records correctly from results/.
ln -sfn /prototypes/round8/casefix/results/full-ci-download-checksums.json results/full-ci-download-checksums.json
ln -sfn /prototypes/round8/casefix/results/full-ci-file-manifest.json results/full-ci-file-manifest.json
bash "$root/casefix/patches/start_full_ci_container.sh" chainset 5 > results/container-setup.log 2>&1
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-chainset
mv asmlab asmlab-env
ln -s /prototypes/round8/casefix/asmlab asmlab
docker exec "$container" bash -c 'mkdir -p /venv/captures; ln -s /venv/captures results/cap; bash patches/install_python.sh' > results/python-setup.log 2>&1
docker exec "$container" bash -c 'source patches/env.sh; python patches/smoke_torch.py; python patches/smoke_aiter.py' > results/smoke.log 2>&1
python3 drivers/batch.py specs/merged-manifest.json > results/batch.log 2>&1
